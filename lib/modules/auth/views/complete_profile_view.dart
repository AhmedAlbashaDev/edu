import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:edu_app/modules/auth/views/sign_in_view.dart';
import 'package:edu_app/modules/home/views/root_view.dart';
import 'package:flutter/gestures.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:pinput/pinput.dart';

import '../../../core/custom_navigator.dart';
import '../../../core/custom_text_form_field.dart';
import '../../../core/providers/core_providers.dart';
import '../view_models/update_mobile_user_details_vm.dart';
import '../../export_ui_imports.dart';
import 'dart:ui' as ui;
import '../../../core/toast_messages.dart';

enum GenderTypeEnum {
  MALE,
  FEMALE,
}

/// GENDER PROVIDER
final genderProvider = StateProvider<GenderTypeEnum?>((ref) => null);

class CompleteProfileView extends ConsumerStatefulWidget {
  const CompleteProfileView({super.key});

  @override
  ConsumerState createState() => _CompleteProfileViewState();
}

class _CompleteProfileViewState extends ConsumerState<CompleteProfileView> {

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Timer? _timer;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(updateMobileUserDetailsVMProvider, (prev, next) {
      next.whenOrNull(
        success: (data) {
          // Navigate to next screen or show success message
          ToastUtil.show(context, 'تم حفظ البيانات بنجاح', type: ToastType.success);
          CustomNavigator.pushAndRemoveUntil(context, RootView());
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
                        "أكمل ملفك الشخصي",
                        style: AppTextStyle.bold.copyWith(
                          fontSize: 26,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    VerticalSpace(space: 7),
                    AutoSizeText(
                      "لا تقلق، أنت فقط من يمكنه رؤية بياناتك الشخصية، ولن يتمكن أي شخص آخر من رؤيتها",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.regular.copyWith(
                        fontSize: 16,
                        color: AppColors.white,
                      ),
                    ),
                    VerticalSpace(space: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: Image.asset(
                        Assets.images.ninja.path,
                        height: 120.h,
                        width: 120.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                    VerticalSpace(space: 20),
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
                          Directionality(
                            textDirection: ui.TextDirection.ltr,
                            child: IntlPhoneField(
                              readOnly: true,
                              enabled: false,
                              controller: TextEditingController(text: ref.read(phoneProvider).number),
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
                          VerticalSpace(space: 15),
                          CustomTextFormField(
                            controller: name,
                            hint: 'الاسم بالكامل'.tr(context:context),
                            textInputType: TextInputType.visiblePassword,
                            validator: (text) {

                              if (text?.isEmpty ?? true) {
                                return 'هذا الحقل مطلوب';
                              }

                              return null;
                            },
                          ),
                          VerticalSpace(space: 15),
                          CustomTextFormField(
                            controller: email,
                            hint: 'البريد الاكتروني'.tr(context:context),
                            textInputType: TextInputType.emailAddress,
                            validator: (text) {

                              if (text?.isEmpty ?? true) {
                                return 'هذا الحقل مطلوب';
                              }

                              return null;
                            },
                          ),
                          VerticalSpace(space: 15),
                          // Gender Dropdown (maps to GenderEnum: MALE/FEMALE)
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: DropdownButtonFormField<GenderTypeEnum>(
                              value: ref.watch(genderProvider),
                              decoration: InputDecoration(
                                hintText: 'الجنس',
                                hintStyle: AppTextStyle.regular.copyWith(color: AppColors.grey),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                              ),
                              items: const [
                                DropdownMenuItem(value: GenderTypeEnum.MALE, child: Text('ذكر')),
                                DropdownMenuItem(value: GenderTypeEnum.FEMALE, child: Text('انثي')),
                              ],
                              onChanged: (value) {
                                ref.read(genderProvider.notifier).state = value;
                              },
                              validator: (value) {
                                if (value == null) {
                                  return 'هذا الحقل مطلوب';
                                }
                                return null;
                              },
                            ),
                          ),
                          VerticalSpace(space: 20),
                          Consumer(
                            builder: (context, ref, child) {
                              final vmState = ref.watch(updateMobileUserDetailsVMProvider);
                              
                              return CustomButton(
                                text: 'حفظ',
                                width: double.infinity,
                                textColor: AppColors.white,
                                bgColor: AppColors.primary,
                                isLoading: vmState.isLoading,
                                onPressed: vmState.isLoading ? null : () async {
                                  if(_formKey.currentState?.validate() != true) return;
                                  
                                  await ref.read(updateMobileUserDetailsVMProvider.notifier).updateMobileUserDetails(
                                    variables: {
                                      'name': name.text.trim(),
                                      'email': email.text.trim(),
                                      'gender': ref.read(genderProvider)?.name,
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
