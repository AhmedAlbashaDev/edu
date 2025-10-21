import 'package:auto_size_text/auto_size_text.dart';
import 'package:edu_app/core/text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors.dart';
import 'custom_spaces.dart';

class CustomTextFormField extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final String? suffixText;
  final String? initialValue;
  final Widget? prefixIcon;
  final bool readOnly;
  final bool required;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final TextInputType textInputType;
  final TextInputAction inputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Color? fillColor;
  final Color? borderColor;
  final double borderWidth;
  final TextStyle? hintStyle;
  final int maxLines;
  final int? maxLength;
  final bool isPassword;
  final bool isCountryPicker;
  final bool isShowBorder;
  final bool isIcon;
  final bool isShowSuffixIcon;
  final bool isShowPrefixIcon;
  final VoidCallback? onTap;
  final dynamic onChanged;
  final VoidCallback? onSuffixTap;
  final String? suffixIconUrl;
  final bool isSearch;
  final bool isDropDown;
  final VoidCallback? onSubmit;
  final bool isEnabled;
  final TextCapitalization capitalization;
  final String? errorText;
  final double borderRadius;
  final FormFieldValidator? validator;
  final TextAlign? textAlign;
  final TextStyle? textStyle;
  final String? label;
  final bool? hideLabel;
  final bool textOnlyInput;

  const CustomTextFormField(
      {super.key,
      this.hint = '',
      this.controller,
      this.suffixIcon,
      this.initialValue,
      this.suffixText,
      this.prefixIcon,
      this.readOnly = false,
      this.borderRadius = 8,
      this.focusNode,
      this.required = false,
      this.nextFocus,
      this.hintStyle,
      this.isDropDown = false,
      this.isEnabled = true,
      this.textInputType = TextInputType.text,
      this.inputAction = TextInputAction.next,
      this.inputFormatters,
      this.maxLines = 1,
      this.maxLength,
      this.onSuffixTap,
      this.fillColor = AppColors.white,
      this.borderWidth = .7,
      this.borderColor = AppColors.border,
      this.onSubmit,
      this.onChanged,
      this.capitalization = TextCapitalization.none,
      this.isCountryPicker = false,
      this.isShowBorder = false,
      this.isShowSuffixIcon = false,
      this.isShowPrefixIcon = false,
      this.onTap,
      this.isIcon = false,
      this.isPassword = false,
      this.suffixIconUrl,
      this.errorText,
      this.isSearch = false,
      this.validator,
      this.textAlign = TextAlign.start,
      this.textStyle,
      this.label,
      this.hideLabel = false,
      this.textOnlyInput = false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      maxLines: maxLines,
      controller: controller,
      focusNode: focusNode,
      style: textStyle ?? AppTextStyle.medium,
      textAlign: textAlign ?? TextAlign.start,
      textInputAction: inputAction,
      keyboardType: textInputType,
      readOnly: readOnly,
      cursorColor: AppColors.grey,
      textCapitalization: capitalization,
      enabled: isEnabled,
      autofocus: false,
      validator: validator,
      maxLength: maxLength,
      obscureText: isPassword ? isPassword : false,
      inputFormatters: inputFormatters ??
          (textInputType == TextInputType.phone
              ? <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(RegExp('[0-9+]')),

                  LengthLimitingTextInputFormatter(15),
                  // FilteringTextInputFormatter.deny(RegExp(r'^.{0,6}$')),
                ]
              : textInputType == TextInputType.number
                  ? <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                    ]
                  : textOnlyInput
                      ? [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z\s]'))
                        ]
                      : null),
      decoration: InputDecoration(
// errorStyle: ,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          borderSide: BorderSide(
              width: borderWidth, color: borderColor ?? AppColors.grey),
        ),
        label: hideLabel == true
            ? null
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AutoSizeText(
                    label ?? hint,
                    style: AppTextStyle.medium,
                    minFontSize: 8,
                  ),
                  if (required) ...[
                    HorizontalSpace(space: 1),
                    AutoSizeText(
                      '*',
                      style:
                          AppTextStyle.medium.copyWith(color: AppColors.error),
                    ),
                  ]
                ],
              ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          borderSide: BorderSide(
              width: borderWidth, color: borderColor ?? AppColors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          borderSide: BorderSide(
              width: borderWidth, color: borderColor ?? AppColors.grey),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          borderSide: BorderSide(width: borderWidth, color: AppColors.error),
        ),
        errorStyle:
            AppTextStyle.medium.copyWith(color: AppColors.error, fontSize: 12),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
            borderSide: BorderSide(width: borderWidth, color: AppColors.error)),
        isDense: true,
        hintText: hint,
        hintStyle: hintStyle ??
            AppTextStyle.regular.copyWith(fontSize: 14, color: AppColors.grey),
        fillColor: fillColor,
        filled: true,
        // prefixIconConstraints: const BoxConstraints(minWidth: 13, maxHeight: 10),
        suffixText: suffixText,
        suffixStyle: AppTextStyle.semiBold.copyWith(color: AppColors.grey),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
      onTap: onTap,
      onChanged: onChanged,
      onFieldSubmitted: (text) => nextFocus != null
          ? FocusScope.of(context).requestFocus(nextFocus)
          : onSubmit != null
              ? onSubmit!()
              : null,
    );
  }
}
