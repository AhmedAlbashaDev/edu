import 'package:edu_app/modules/auth/view_models/register_device_token_vm.dart';
import 'package:edu_app/services/local_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/custom_exception.dart';
import '../../../core/providers/core_providers.dart';
import '../../../models/response_state.dart';
import 'get_mobile_user_details_vm.dart';

final splashVMProvider = StateNotifierProvider<ViewModel, ResponseState>((ref) {
  return ViewModel(ref);
});

class ViewModel extends StateNotifier<ResponseState> {
  final Ref ref;

  ViewModel(this.ref) : super(const ResponseState.idle());

  checkLocalUser() async {
    state = const ResponseState.loading();

    // ref.read(localStorageProvider).clear();

    await Future.delayed(Duration(seconds: 2));

    final localStorage =  ref.read(localStorageProvider);

    final token = await localStorage.getToken();

    final refreshToken = await localStorage.get('refresh_token');

    ref.read(firebaseUserId.notifier).state = await localStorage.get('firebase_user_id');

    ref.read(firebaseUserToken.notifier).state = await localStorage.get('firebase_user_token');

    if (token != null && token.isNotEmpty) {
      ref.read(tokenProvider.notifier).state = token;

      ref.read(refreshTokenProvider.notifier).state = refreshToken;

      state = ResponseState.success(true,);
    } else {
      state = ResponseState.error(
           CustomException(
            errorStatusCode: 401,
            errorMessage: 'Unauthorized',
            errorType: 'error',
          ));
    }
  }
}
