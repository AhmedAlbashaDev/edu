
import 'package:edu_app/core/toast_messages.dart';
import 'package:edu_app/modules/auth/view_models/splash_vm.dart';
import 'package:edu_app/modules/auth/views/on_boarding_view.dart';
import 'package:edu_app/modules/auth/views/sign_in_view.dart';
import 'package:edu_app/services/local_storage.dart';

import '../../../core/custom_navigator.dart';
import '../../../core/providers/core_providers.dart';
import '../../export_ui_imports.dart';
import '../../home/views/root_view.dart';
import '../view_models/register_device_token_vm.dart';
import '../view_models/get_mobile_user_details_vm.dart';
import 'complete_profile_view.dart';

class SplashView extends ConsumerStatefulWidget {
  const SplashView({super.key});

  @override
  ConsumerState createState() => _SplashViewState();
}

class _SplashViewState extends ConsumerState<SplashView> {

  @override
  void initState() {
    Future.microtask((){
      ref.read(splashVMProvider.notifier).checkLocalUser();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(splashVMProvider, (prev,next){
      next.whenOrNull(
        success: (data)  async {
          // Fetch user details when token exists
          ref.read(getMobileUserDetailsVMProvider.notifier).fetch();
        },
        error: (error) async {
          if(await ref.read(localStorageProvider).get('is_onboarding_viewed') == null){
            CustomNavigator.pushAndRemoveUntil(context, OnBoardingView());
          }
          else{
            if(await ref.read(localStorageProvider).get('firebase_user_id') == null){
              ref.read(registerDeviceTokenVMProvider.notifier).registerDeviceToken();
            }
            CustomNavigator.pushAndRemoveUntil(context, SignInView());
          }
        }
      );
    });

    ref.listen(registerDeviceTokenVMProvider, (prev, next) async {
      next.whenOrNull(
        success: (_) {
          // Navigate to root screen after successful registration
          CustomNavigator.pushAndRemoveUntil(context, const RootView());
        },
      );
    });

    ref.listen(getMobileUserDetailsVMProvider, (prev, next) async {
      next.whenOrNull(
        success: (_) {
          // Decide navigation based on user details
          final user = ref.read(userProvider);
          if (user != null && (user.name != null && user.name!.trim().isNotEmpty)) {
            CustomNavigator.pushAndRemoveUntil(context, RootView());
          } else {
            CustomNavigator.pushAndRemoveUntil(context, CompleteProfileView());
          }
        },
          error: (error) async {
            ToastUtil.show(context, 'انتهت الجلسه قم بتسجيل الدخول مره اخرى',type: ToastType.error);
            CustomNavigator.pushAndRemoveUntil(context, SignInView());
          }
      );
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Image.asset(
           Assets.images.appLogo.path,
            height: 110.h,
            width: 110.h,
          ),
        ),
      ),
    );
  }
}
