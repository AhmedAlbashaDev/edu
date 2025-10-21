import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/providers/graphql_network_provider.dart';
import '../../../core/providers/core_providers.dart';
import '../../../models/response_state.dart';
import '../../../models/user_model.dart';
import '../../../services/local_storage.dart';
import '../queries/get_mobile_user_details_query.dart';
import '../../../core/custom_exception.dart';
import 'package:intl_phone_field/phone_number.dart';
import '../views/sign_in_view.dart';

final getMobileUserDetailsVMProvider =
    StateNotifierProvider<GetMobileUserDetailsViewModel, ResponseState>((ref) {
  return GetMobileUserDetailsViewModel(ref);
});

class GetMobileUserDetailsViewModel extends StateNotifier<ResponseState> {
  final Ref ref;

  GetMobileUserDetailsViewModel(this.ref) : super(const ResponseState.idle());

  Future<void> fetch() async {
    state = const ResponseState.loading();

    try {
      final client = ref.read(graphQLClientNetworkProvider);

      final result = await client.query(
        QueryOptions(
          document: gql(getMobileUserDetailsQuery),
          fetchPolicy: FetchPolicy.networkOnly,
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

      final data = result.data?['getMobileUserDetails'];
      if (data != null) {
        final user = UserModel.fromJson(Map<String, dynamic>.from(data));
        ref.read(userProvider.notifier).state = user;
        // Update phone provider from user mobileNumber
        final mobile = user.mobileNumber?.replaceAll(' ', '');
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
      state = ResponseState.success(data);
    } catch (e) {
      await ref.read(localStorageProvider).setToken('');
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


