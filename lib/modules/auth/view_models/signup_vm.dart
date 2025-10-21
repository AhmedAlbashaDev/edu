import 'package:edu_app/core/providers/core_providers.dart';
import 'package:edu_app/services/local_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/providers/graphql_network_provider.dart';
import '../../../models/response_state.dart';
import '../queries/signup_mutation.dart';
import '../../../core/custom_exception.dart';

final signupVMProvider =
    StateNotifierProvider<SignupViewModel, ResponseState>((ref) {
  return SignupViewModel(ref);
});

class SignupViewModel extends StateNotifier<ResponseState> {
  final Ref ref;

  SignupViewModel(this.ref) : super(const ResponseState.idle());

  Future<void> signup({
    required String mobileNumber,
  }) async {
    state = const ResponseState.loading();

    try {
      final client = ref.read(graphQLClientNetworkProvider);

      final userId = ref.read(firebaseUserId);

      mobileNumber = mobileNumber.replaceAll('+', '');

      final result = await client.mutate(
        MutationOptions(
          document: gql(signupMutation),
          variables: {
            'signupInput': {
              'mobileNumber': mobileNumber,
              'userId': userId,
            },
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

      final data = result.data?['signupMobileUser'];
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
