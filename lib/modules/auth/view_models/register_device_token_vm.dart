import 'dart:developer';
import 'dart:io';

import 'package:edu_app/core/providers/core_providers.dart';
import 'package:edu_app/services/local_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/providers/graphql_network_provider.dart';
import '../../../models/response_state.dart';
import '../../../services/firebase_notification_service.dart';
import '../queries/register_device_token_mutation.dart';
import '../../../core/custom_exception.dart';

final registerDeviceTokenVMProvider =
    StateNotifierProvider<RegisterDeviceTokenViewModel, ResponseState>((ref) {
  return RegisterDeviceTokenViewModel(ref);
});

class RegisterDeviceTokenViewModel extends StateNotifier<ResponseState> {
  final Ref ref;

  RegisterDeviceTokenViewModel(this.ref) : super(const ResponseState.idle());

  Future<void> registerDeviceToken() async {
    state = const ResponseState.loading();

    Future.delayed(const Duration(seconds: 1));

    final fcm = await ref
        .read(firebaseNotificationServiceProvider)
        .getToken();

    final platform = Platform.isAndroid ? 'ANDROID' : 'IOS';

    Map<String, dynamic> variables = {'token': fcm, 'platform': platform};

    try {
      final client = ref.read(graphQLClientNetworkProvider);

      final result = await client.mutate(
        MutationOptions(
          document: gql(registerDeviceTokenMutation),
          variables: {
            'registerDeviceInput': variables,
          },
        ),
      );

      if (result.hasException) {
        final message = handleExceptionMessage(result.exception);
        state = ResponseState.error(
          CustomException(
            errorStatusCode: 400,
            errorMessage: message,
            errorType: 'error',
          ),
        );
        return;
      }

      final data = result.data?['registerDeviceToken'];
      await ref.read(localStorageProvider).set('firebase_user_id', data['id']);
      await ref.read(localStorageProvider).set('firebase_user_token', data['token']);
      ref.read(firebaseUserId.notifier).state = data['id'];
      ref.read(firebaseUserToken.notifier).state = data['token'];
      // log('data: $data');
      state = ResponseState.success(data);
    } catch (e) {
      state = ResponseState.error(
        CustomException(
          errorStatusCode: 500,
          errorMessage: e.toString(),
          errorType: 'error',
        ),
      );
    }
  }
}


