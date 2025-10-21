import 'dart:io';

import 'package:edu_app/modules/auth/views/sign_in_view.dart';

import '../../../core/custom_navigator.dart';
import '../../../services/firebase_notification_service.dart';
import '../../auth/view_models/register_device_token_vm.dart';
import '../../export_ui_imports.dart';
import '../../home/views/root_view.dart';

class StartMockTestView extends ConsumerWidget {
  const StartMockTestView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(registerDeviceTokenVMProvider, (prev, next) async {
      next.whenOrNull(
        success: (_) {
          // Navigate to root screen after successful registration

          CustomNavigator.pushAndRemoveUntil(context, const SignInView());
        },
      );
    });

    final vmState = ref.watch(registerDeviceTokenVMProvider);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(25.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              VerticalSpace(space: 100.h),
              Center(
                child: SvgPicture.asset(
                  Assets.images.askMock.path,
                  width: 323.w,
                  height: 274.h,
                ),
              ),
              VerticalSpace(space: 40.h),
              AutoSizeText(
                'ابدأ باختبار تحديد المستوى',
                style: AppTextStyle.bold.copyWith(fontSize: 18),
              ),
              VerticalSpace(space: 10.h),
              AutoSizeText(
                '''خذ اختبارًا قصيرًا يساعدنا في تحديد مستواك، حتى نتمكن من تهيئة الاختبارات التجريبية بما يناسبك.
يمكنك أيضًا تخطي الاختبار.''',
                style: AppTextStyle.regular.copyWith(fontSize: 14),
                textAlign: TextAlign.center,
              ),
              VerticalSpace(space: 25.h),
              CustomButton(
                isLoading: vmState.isLoading,
                onPressed: vmState.isLoading ? null : (){} ,
                text: 'أخذ الاختبار',
                textColor: AppColors.white,
                bgColor: AppColors.primary,
              ),
              VerticalSpace(space: 15.h),
              CustomButton(
                onPressed: () async {

                        if(vmState.isLoading) return;

                        ref
                            .read(registerDeviceTokenVMProvider.notifier)
                            .registerDeviceToken();
                      },
                isLoading: vmState.isLoading,
                text: 'تخطي الآن',
                textColor: AppColors.primary,
                bgColor: AppColors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
