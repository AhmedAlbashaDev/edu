
import 'package:auto_size_text/auto_size_text.dart';
import 'package:edu_app/services/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/colors.dart';
import '../../../core/custom_navigator.dart';
import '../../../core/providers/core_providers.dart';
import '../../../main.dart';
import '../../../models/response_state.dart';
import '../../../core/toast_messages.dart';

final logoutProvider = StateNotifierProvider<LogoutViewModel,ResponseState>((ref) {
  return LogoutViewModel(ref);
});


class LogoutViewModel extends StateNotifier<ResponseState> {

  final Ref ref;

  LogoutViewModel(this.ref) : super(const ResponseState.idle());

  logout() async {
    ref.read(userProvider.notifier).state = null;
    ref.read(tokenProvider.notifier).state = null;
    ref.read(refreshTokenProvider.notifier).state = null;
    ref.read(localStorageProvider).clear();

    if (globalNavigatorKey.currentContext != null) {
      ToastUtil.show(globalNavigatorKey.currentContext!, 'Something went wrong .. Please login again', type: ToastType.error);
    }
    // CustomNavigator.pushAndRemoveUntil(globalNavigatorKey.currentContext!, LoginView());
  }

}