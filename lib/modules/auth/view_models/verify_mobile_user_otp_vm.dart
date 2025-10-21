import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/providers/graphql_network_provider.dart';
import '../../../core/providers/core_providers.dart';
import '../../../models/response_state.dart';
import '../../../models/user_model.dart';
import 'package:intl_phone_field/phone_number.dart';
import '../../../services/local_storage.dart';
import '../queries/verify_mobile_user_otp_mutation.dart';
import '../../../core/custom_exception.dart';
import '../views/sign_in_view.dart';

final verifyMobileUserOtpVMProvider =
    StateNotifierProvider<VerifyMobileUserOtpViewModel, ResponseState>((ref) {
  return VerifyMobileUserOtpViewModel(ref);
});

class VerifyMobileUserOtpViewModel extends StateNotifier<ResponseState> {
  final Ref ref;

  VerifyMobileUserOtpViewModel(this.ref) : super(const ResponseState.idle());

  Future<void> verifyMobileUserOtp({
    required Map<String, dynamic> variables,
  }) async {
    state = const ResponseState.loading();

    try {
      final client = ref.read(graphQLClientNetworkProvider);

      final result = await client.mutate(
        MutationOptions(
          document: gql(verifyMobileUserOtpMutation),
          variables: {
            'verifyOtpInput': variables,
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

      final data = result.data?['verifyMobileUserOtp'];
      
      // Update user provider with returned user data
      if (data?['mobileUser'] != null) {
        final userData = data['mobileUser'];
        final userModel = UserModel.fromJson(userData);
        ref.read(userProvider.notifier).state = userModel;
        // Update phone provider from user mobileNumber
        final mobile = userModel.mobileNumber?.replaceAll(' ', '');
        if (mobile != null && mobile.isNotEmpty) {
          final match = RegExp(r'^\+?(\d{1,3})(\d+)$').firstMatch(mobile);
          final extractedCode = match?.group(1) ?? '';
          final localNumber = match?.group(2) ?? mobile;
          ref.read(phoneProvider.notifier).state = PhoneNumber(
            countryISOCode: '',
            countryCode: extractedCode,
            number: localNumber,
          );
        }
      }
      
      // Update token provider if token is returned
      if (data?['token'] != null) {
        await ref.read(localStorageProvider).setToken(data['token']);
        ref.read(tokenProvider.notifier).state = data['token'];
      }
      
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
