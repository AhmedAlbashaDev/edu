import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/providers/graphql_network_provider.dart';
import '../../../models/response_state.dart';
import '../queries/update_mobile_user_details_mutation.dart';
import '../../../core/custom_exception.dart';

final updateMobileUserDetailsVMProvider =
    StateNotifierProvider<UpdateMobileUserDetailsViewModel, ResponseState>((ref) {
  return UpdateMobileUserDetailsViewModel(ref);
});

class UpdateMobileUserDetailsViewModel extends StateNotifier<ResponseState> {
  final Ref ref;

  UpdateMobileUserDetailsViewModel(this.ref) : super(const ResponseState.idle());

  Future<void> updateMobileUserDetails({
    required Map<String, dynamic> variables,
  }) async {
    state = const ResponseState.loading();

    try {
      final client = ref.read(graphQLClientNetworkProvider);

      final result = await client.mutate(
        MutationOptions(
          document: gql(updateMobileUserDetailsMutation),
          variables: {
            'updateInput': variables,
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

      final data = result.data?['updateMobileUserDetails'];
      ref.read(userProvider.notifier).state = data?['mobileUser'];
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
