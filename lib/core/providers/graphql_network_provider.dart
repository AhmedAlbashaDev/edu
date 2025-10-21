import 'dart:convert';

import 'package:edu_app/core/providers/core_providers.dart';
import 'package:edu_app/services/local_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:graphql_flutter/graphql_flutter.dart';

import 'dart:async';

import '../../modules/auth/view_models/logout.dart';
import '../constant.dart';

class TokenInterceptor extends Link {
  final Ref ref; // Reference to Riverpod state

  TokenInterceptor({required this.ref});

  @override
  Stream<Response> request(Request request, [NextLink? forward]) async* {
    print('New Request happen ${ref.read(currentAppLocaleProvider).name}');
    if (forward == null) return;

    // Retrieve token from Riverpod state
    String? token = ref.read(tokenProvider);
    String? refreshToken = ref.read(refreshTokenProvider);

    // Attach token to request headers using Authorization Bearer and other headers
    if (token != null) {
      request = request.withContextEntry<HttpLinkHeaders>(
        HttpLinkHeaders(headers: {
          'Authorization': 'Bearer $token',
          'x-platform': 'MOBILE',
          'Accept-Language': ref.watch(currentAppLocaleProvider).name,
        }),
      );
    } else {
      request = request.withContextEntry<HttpLinkHeaders>(
        HttpLinkHeaders(headers: {
          'x-platform': 'MOBILE',
          'Accept-Language': ref.watch(currentAppLocaleProvider).name,
        }),
      );
    }

    // Log request details
    try {
      final vars = request.variables;
      final reqHeaders = request.context.entry<HttpLinkHeaders>()?.headers;
      print('[GraphQL] → Variables: $vars');
      print('[GraphQL] → Headers: $reqHeaders');
    } catch (e) {
      print('[GraphQL] → Request log error: $e');
    }

    // Send request
    Stream<Response> responseStream = forward(request);

    bool shouldRetry = false;
    Response? firstResponse;

    await for (Response response in responseStream) {
      if ((token != null && token.isNotEmpty) && _isTokenExpired(token)) {
        shouldRetry = true;
        firstResponse = response;
        break;
      } else {
        // Log response details
        try {
          final opName = request.operation.operationName;
          final respCtx = response.context.entry<HttpLinkResponseContext>();
          final status = respCtx?.statusCode;
          final headers = respCtx?.headers;
          final errors = response.errors;
          print('[GraphQL] ← Response: op=$opName status=$status');
          if (errors != null && errors.isNotEmpty) {
            print('[GraphQL] ← Errors: ${errors.map((e) => e.message).toList()}');
          }
          print('[GraphQL] ← Data: ${response.data}');
          // print('[GraphQL] ← Headers: $headers');
        } catch (e) {
          print('[GraphQL] ← Response log error: $e');
        }

        yield response;
      }
    }

    // Refresh token if needed and retry request
    if (shouldRetry) {
      print('New Request happen shouldRetry true');
      bool refreshSuccess = await _refreshToken();

      if (refreshSuccess) {
        print('New Request happen refreshSuccess true');
        // Retry the request with the refreshed session
        String? token = ref.read(tokenProvider);
        request = request.updateContextEntry<HttpLinkHeaders>((HttpLinkHeaders? headers) {
          return HttpLinkHeaders(
            headers: {
              ...?headers?.headers, // Preserve existing headers
              if (token != null) 'Authorization': 'Bearer $token',
            },
          );
        });
        // Log retried request
        try {
          final opName = request.operation.operationName;
          final vars = request.variables;
          final reqHeaders = request.context.entry<HttpLinkHeaders>()?.headers;
          print('[GraphQL] → Retrying Request: op=$opName');
          print('[GraphQL] → Variables: $vars');
        } catch (e) {
          print('[GraphQL] → Retry log error: $e');
        }
        yield* forward(request);
      } else {
        print('New Request happen refreshSuccess false');
        // Token refresh failed, return the original failed response
        yield firstResponse!;
      }
    }
  }

  // Check if the response contains a token expiration error
  bool _isTokenExpired(String? token) {
    if (token == null || token.isEmpty)
      return true; // Treat empty token as expired

    try {
      // Decode JWT without verification
      final parts = token.split('.');
      if (parts.length != 3) {
        return true; // Invalid token format
      }

      final payload = json
          .decode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));

      if (payload['exp'] != null) {
        final expiryDate =
            DateTime.fromMillisecondsSinceEpoch(payload['exp'] * 1000);
        return expiryDate.isBefore(DateTime.now()); // Returns true if expired
      }
      return true; // No expiration field means we assume it's expired
    } catch (e) {
      print("JWT Decode Error: $e");
      return true; // Error in decoding, assume expired
    }
  }

  // Call refresh token mutation and return true if successful
  Future<bool> _refreshToken() async {
    String? refreshToken = ref.read(refreshTokenProvider);
    if (refreshToken == null) return false;

    // Create a separate refresh client (AVOIDS circular dependency)
    final HttpLink refreshLink = HttpLink(
      AppConstant.server,
      defaultHeaders: {
        'Cookie': 'refresh_token=$refreshToken',
      },
    );

    final GraphQLClient refreshClient = GraphQLClient(
        link: refreshLink,
        cache: GraphQLCache(),
        queryRequestTimeout: Duration(seconds: 10));

    const String refreshMutation = '''
    mutation Refresh {
      refresh {
        code
        success
        message
      }
    }
    ''';

    final MutationOptions options = MutationOptions(
      document: gql(refreshMutation),
    );

    final QueryResult result = await refreshClient.mutate(options);

    if (result.hasException) {
      print("Token refresh failed: ${result.exception.toString()}");
      ref.read(logoutProvider.notifier).logout();
      return false;
    }

    final bool success = result.data?['refresh']['success'] ?? false;
    if (success) {
      final response = result.context.entry<HttpLinkResponseContext>()?.headers;

      if (response != null && response['set-cookie'] != null) {
        final cookies = response['set-cookie'];

        final accessToken = extractToken(cookies ?? '', 'access_token');
        final refreshToken = extractToken(cookies ?? '', 'refresh_token');

        ref.read(tokenProvider.notifier).state = accessToken;
        ref.read(refreshTokenProvider.notifier).state = refreshToken;

        ref.read(localStorageProvider).set('access_token', accessToken);
        ref.read(localStorageProvider).set('refresh_token', refreshToken);
      }
    } else {
      ref.read(logoutProvider.notifier).logout();
    }
    return success;
  }

  String? extractToken(String cookies, String key) {
    // Split the cookies into individual key-value pairs
    final cookieList = cookies.split(',').expand((c) => c.split(';')).toList();

    // Find the cookie that starts with the key
    for (final cookie in cookieList) {
      if (cookie.trim().startsWith('$key=')) {
        return cookie.trim().substring('$key='.length);
      }
    }
    return null; // Return null if the key is not found
  }
}

// Riverpod GraphQL Client Provider with Token Handling
final graphQLClientNetworkProvider = StateProvider<GraphQLClient>((ref) {
  final HttpLink httpLink = HttpLink(
    AppConstant.server,
    defaultHeaders: {
      'x-platform': 'MOBILE',
      'Accept-Language': ref.watch(currentAppLocaleProvider).name,
    },
  );

  // Attach token middleware
  final Link authLink = TokenInterceptor(ref: ref).concat(httpLink);

  return GraphQLClient(
      link: authLink,
      cache: GraphQLCache(),
      queryRequestTimeout: Duration(seconds: 25));
}, name: 'GraphQl');

String handleExceptionMessage(dynamic exception) {
  try {
    // Check for known GraphQL error structure
    if (exception is OperationException) {
      if (exception.graphqlErrors.isNotEmpty) {
        return exception
            .graphqlErrors.first.message; // Return the first error message
      } else if (exception.linkException != null) {
        return exception.linkException
            .toString(); // Return link-level exception
      }
    }

    // Attempt to extract message from the exception string
    if (exception.toString().contains('message')) {
      final messageRegex = RegExp(r'message: (.*?)(,|$)');
      final match = messageRegex.firstMatch(exception.toString());
      if (match != null) {
        return match.group(1) ?? 'Unknown error occurred.';
      }
    }

    // Fallback to exception's string representation
    return exception.toString();
  } catch (_) {
    // Handle unexpected parsing errors
    return 'An error occurred, but the message could not be extracted.';
  }
}
