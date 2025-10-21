import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:edu_app/core/custom_navigator.dart';
import 'package:edu_app/modules/auth/view_models/register_device_token_vm.dart';
import 'package:edu_app/modules/auth/views/verification_view.dart';
import 'package:flutter/gestures.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

import '../../export_ui_imports.dart';
import 'dart:ui' as ui;
import '../view_models/signup_vm.dart';
import '../../../core/toast_messages.dart';

final phoneProvider = StateProvider<PhoneNumber>(
  (ref) => PhoneNumber(countryISOCode: '', countryCode: '966', number: ''),
);

final termsAndConditionsProvider = StateProvider<bool>((ref) => false);

class SignInView extends ConsumerStatefulWidget {
  const SignInView({super.key});

  @override
  ConsumerState createState() => _SignInViewState();
}

class _SignInViewState extends ConsumerState<SignInView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.refresh(phoneProvider);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(signupVMProvider, (prev, next) {
      next.whenOrNull(
        success: (_) {
          ToastUtil.show(context, 'تم ارسال الرمز الي هاتفك');
          CustomNavigator.push(context, const VerificationView());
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
              VerticalSpace(space: 70),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Center(
                      child: AutoSizeText(
                        "تسجيل الدخول",
                        style: AppTextStyle.bold.copyWith(
                          fontSize: 26,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    VerticalSpace(space: 7),
                    AutoSizeText(
                      "أدخل رقم هاتفك للتحقق، ثم أدخل الرمز المرسل إليك.",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.regular.copyWith(
                        fontSize: 16,
                        color: AppColors.white,
                      ),
                    ),
                    VerticalSpace(space: 30),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: Image.asset(
                        Assets.images.visitor2.path,
                        height: 120,
                        width: 120,
                        fit: BoxFit.fill,
                      ),
                    ),
                    VerticalSpace(space: 20),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          VerticalSpace(space: 30),
                          Directionality(
                            textDirection: ui.TextDirection.ltr,
                            child: IntlPhoneField(
                              keyboardType: TextInputType.phone,
                              autovalidateMode: AutovalidateMode.onUnfocus,
                              languageCode: context.locale.languageCode,
                              invalidNumberMessage: 'رقم الهاتف خاطي',
                              style: AppTextStyle.regular,
                              dropdownTextStyle: AppTextStyle.medium,
                              showCountryFlag: true,
                              showDropdownIcon: false,
                              searchText: 'البحث عن بلد',
                              decoration: InputDecoration(
                                labelText: 'رقم الهاتف',
                                hintText: '5XX XXX XXX',
                                labelStyle: AppTextStyle.medium.copyWith(
                                  color: AppColors.grey,
                                ),
                                hintStyle: AppTextStyle.regular.copyWith(
                                  color: AppColors.grey,
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.border,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.primary,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              initialCountryCode: 'SA',
                              onChanged: (val) {
                                // store only the national number for your length check, or use completeNumber if you prefer
                                val.completeNumber;
                                print(val.completeNumber);
                                ref.read(phoneProvider.notifier).state = val;
                              },
                            ),
                          ),
                          VerticalSpace(space: 5),
                          CheckboxListTile(
                            value: ref.watch(termsAndConditionsProvider),
                            onChanged: (value) {
                              ref
                                      .read(termsAndConditionsProvider.notifier)
                                      .state =
                                  value!;
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                            activeColor: AppColors.primary,
                            title: AutoSizeText.rich(
                              TextSpan(
                                text: 'بتسجيل الدخول انت توافق علي '.tr(),
                                children: [
                                  TextSpan(
                                    text: 'الشروط'.tr(),
                                    style: AppTextStyle.regular.copyWith(
                                      color: AppColors.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.primary,
                                      fontSize: 12,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // CustomNavigator.push(
                                        //   context,
                                        //   TermsView(),
                                        // );
                                      },
                                  ),
                                  TextSpan(text: ' و '),
                                  TextSpan(
                                    text: 'الاحكام'.tr(),
                                    style: AppTextStyle.regular.copyWith(
                                      color: AppColors.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.primary,
                                      fontSize: 12,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // CustomNavigator.push(
                                        //   context,
                                        //   TermsView(),
                                        // );
                                      },
                                  ),
                                ],
                              ),
                              style: AppTextStyle.regular.copyWith(
                                fontSize: 15,
                              ),
                            ),
                            side: BorderSide(color: AppColors.border),
                            checkboxShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          VerticalSpace(space: 10),
                          Builder(
                            builder: (context) {
                              final vmState = ref.watch(signupVMProvider);
                              return CustomButton(
                                enabled: ref.watch(termsAndConditionsProvider) && ref.watch(phoneProvider).number.isNotEmpty,
                                isLoading: vmState.isLoading,
                                onPressed: vmState.isLoading ? null : () async {
                                  if(!_formKey.currentState!.validate()) return;
                                  final phone = ref.read(phoneProvider).completeNumber;
                                  await ref.read(signupVMProvider.notifier).signup(
                                    mobileNumber: phone
                                  );
                                },
                                text: 'تسجيل دخول',
                                textColor: AppColors.white,
                                bgColor: AppColors.primary,
                              );
                            }
                          ),
                          VerticalSpace(space: 5),
                          Center(
                            child: TextButton(
                                onPressed: (){},
                                child: AutoSizeText(
                                  'المتابعة كزائر',
                                  style: AppTextStyle.regular
                                )
                            ),
                          ),
                          VerticalSpace(space: 5),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: AppColors.border,
                                  height: 1,
                                  thickness: 1,
                                ),
                              ),
                              SizedBox(width: 5),
                              AutoSizeText(
                                'أو'.tr(),
                                style: AppTextStyle.regular.copyWith(
                                  fontSize: 14,
                                  color: AppColors.grey,
                                ),
                              ),
                              SizedBox(width: 5),
                              Expanded(
                                child: Divider(
                                  color: AppColors.border,
                                  height: 1,
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),
                          VerticalSpace(space: 20),
                          if(Platform.isAndroid)
                            ...[
                              CustomButton(
                                onPressed: () {
                                  // ref.read(socialAuthProvider.notifier).signInWithApple();
                                },
                                icon: Image.asset(Assets.images.google.path),
                                text: 'تسجيل الدخول باستخدام قوقل'.tr(),
                                textColor: AppColors.grey,
                                bgColor: AppColors.white,
                              ),
                              VerticalSpace(space: 15),
                            ],
                          if(Platform.isIOS)
                            ...[
                              CustomButton(
                                onPressed: () {
                                  // ref.read(socialAuthProvider.notifier).signInWithApple();
                                },
                                icon: Image.asset(Assets.images.apple.path),
                                text: 'تسجيل الدخول باستخدام ابل'.tr(),
                                textColor: AppColors.grey,
                                bgColor: AppColors.white,
                                borderColor: AppColors.border,
                              ),
                              VerticalSpace(space: 15),
                            ],
                          CustomButton(
                            onPressed: () {
                              // ref.read(socialAuthProvider.notifier).signInWithApple();
                            },
                            icon: Image.asset(Assets.images.facebook.path),
                            text: 'تسجيل الدخول باستخدام فيسبوك'.tr(),
                            textColor: AppColors.grey,
                            bgColor: AppColors.white,
                          ),
                          VerticalSpace(space: 10),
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
