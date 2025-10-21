import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:edu_app/modules/auth/views/complete_profile_view.dart';
import 'package:edu_app/modules/auth/views/sign_in_view.dart';
import 'package:flutter/gestures.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:pinput/pinput.dart';

import '../../../core/custom_navigator.dart';
import '../../export_ui_imports.dart';
import 'dart:ui' as ui;
import '../view_models/verify_mobile_user_otp_vm.dart';
import '../../home/views/root_view.dart';
import '../../../core/toast_messages.dart';

final secondLeftProvider = StateProvider<int>((ref) {
  return 60;
});

class VerificationView extends ConsumerStatefulWidget {
  const VerificationView({super.key});

  @override
  ConsumerState createState() => _VerificationViewState();
}

class _VerificationViewState extends ConsumerState<VerificationView> {

  final TextEditingController _otpController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Timer? _timer;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _startCountdown();
    });
    super.initState();
  }

  void _startCountdown() {
    _timer?.cancel();
    ref.read(secondLeftProvider.notifier).update((state) => 120);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (ref.watch(secondLeftProvider) <= 1) {
        t.cancel();
        ref.read(secondLeftProvider.notifier).update((state) => 0);
      } else {
        ref.read(secondLeftProvider.notifier).update((state) => state - 1);
      }
    });
  }

  void _onResend() async {
    if (ref.watch(secondLeftProvider) > 0) return;
    // ref.read(resendActivationEmailProvider.notifier).resend(email: widget.email,platform: 'MOBILE');
  }

  String _formatTimer(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
  @override
  Widget build(BuildContext context) {
    ref.listen(verifyMobileUserOtpVMProvider, (prev, next) {
      next.whenOrNull(
        success: (data) {
          final user = data?['mobileUser'];
          final hasName = (user != null) && (user['name'] != null) && (user['name'].toString().trim().isNotEmpty);
          if (hasName) {
            CustomNavigator.pushAndRemoveUntil(context, const RootView());
          } else {
            ToastUtil.show(context, 'قم باكمال بياناتك اولا');
            CustomNavigator.pushAndRemoveUntil(context, const CompleteProfileView());
          }
        },
        error: (error) {
          ToastUtil.show(context, error.errorMessage ?? '', type: ToastType.error);
        },
      );
    });
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Image.asset(
            "assets/images/background.png",
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            children: [
              VerticalSpace(space: 50),
              Row(
                children: [
                  IconButton(onPressed: (){
                    Navigator.pop(context);
                  } , icon: Icon(Icons.arrow_back_rounded,color: AppColors.white,))
                ],
              ),
              Padding(
                padding: EdgeInsets.all(16.h),
                child: Column(
                  children: [
                    Center(
                      child: AutoSizeText(
                        "رمز التحقق",
                        style: AppTextStyle.bold.copyWith(
                          fontSize: 26,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    VerticalSpace(space: 7),
                    AutoSizeText(
                      "الرجاء إدخال الرمز الذي أرسلناه للتو إلى رقم الهاتف المحمول",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.regular.copyWith(
                        fontSize: 16,
                        color: AppColors.white,
                      ),
                    ),
                    VerticalSpace(space: 7),
                    AutoSizeText(
                      ref.read(phoneProvider).completeNumber,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.regular.copyWith(
                        fontSize: 16,
                        color: AppColors.white,
                      ),
                      textDirection: ui.TextDirection.ltr,
                    ),
                    VerticalSpace(space: 30),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: Image.asset(
                        Assets.images.lock.path,
                        height: 120.h,
                        width: 120.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                    VerticalSpace(space: 30),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          VerticalSpace(space: 20),
                          Center(
                            child: Directionality(
                              textDirection: ui.TextDirection.ltr,
                              child: Pinput(
                                controller: _otpController,
                                length: 4,
                                errorTextStyle: AppTextStyle.regular.copyWith(color: AppColors.error,fontSize: 14),
                                errorBuilder: (tex,te){
                                  return Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      tex ?? '',
                                      style: AppTextStyle.regular.copyWith(color: AppColors.error,fontSize: 14),
                                        textDirection: ui.TextDirection.rtl,
                                      textAlign: TextAlign.center,
                                    ),
                                  );
                                },
                                defaultPinTheme: PinTheme(
                                  width: 52,
                                  height: 60,
                                  textStyle: AppTextStyle.medium.copyWith(fontSize: 25),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    border: Border.all(color: AppColors.border),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                focusedPinTheme: PinTheme(
                                  width: 52,
                                  height: 60,
                                  textStyle: AppTextStyle.medium.copyWith(fontSize: 25),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.primary),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                submittedPinTheme: PinTheme(
                                  width: 52,
                                  height: 60,
                                  textStyle: AppTextStyle.medium.copyWith(fontSize: 25),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    border: Border.all(color: AppColors.border),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                validator: (s) {
                                  if(s?.length != 4){
                                    return 'رمز خاطي';
                                  }
                                  return null;
                                  // return s == '2222' ? null : 'Pin is incorrect';
                                },
                                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                                showCursor: true,
                                onCompleted: (pin) => print(pin),
                              ),
                            ),
                          ),
                          VerticalSpace(space: 10),
                          Center(
                            child: AutoSizeText(
                              _formatTimer(ref.watch(secondLeftProvider)),
                              style: AppTextStyle.medium.copyWith(
                                fontSize: 14,
                              ),
                            ),
                          ),

                          VerticalSpace(space: 10),
                          Center(
                            child: AutoSizeText.rich(
                              TextSpan(
                                  text: '${'لم تستلم الرمز ؟'} ',
                                  children: [
                                    TextSpan(
                                      text: '  '
                                    ),
                                    TextSpan(
                                        text: 'اعد ارسال الرمز',
                                        style: AppTextStyle.bold
                                            .copyWith(color: ref.watch(secondLeftProvider) > 0 ? AppColors.grey :  AppColors.primary),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            _onResend();
                                          }
                                    )
                                  ],
                                  style: AppTextStyle.regular),
                            ),
                          ),
                          VerticalSpace(space: 20),
                          Builder(
                            builder: (context) {
                              final vmState = ref.watch(verifyMobileUserOtpVMProvider);
                              return CustomButton(
                                text: 'تحقق',
                                width: double.infinity,
                                textColor: AppColors.white,
                                bgColor: AppColors.primary,
                                isLoading: vmState.isLoading,
                                onPressed: vmState.isLoading ? null : () async {
                                  if(_formKey.currentState?.validate() != true) return;
                                  await ref.read(verifyMobileUserOtpVMProvider.notifier).verifyMobileUserOtp(
                                    variables: {
                                      'mobileNumber': ref.read(phoneProvider).completeNumber.replaceAll('+', ''),
                                      'otp': _otpController.text.trim(),
                                    },
                                  );
                                },
                              );
                            },
                          ),
                          VerticalSpace(space: 2),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
