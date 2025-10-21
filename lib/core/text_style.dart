import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../main.dart';
import 'colors.dart';

class AppTextStyle {

  static String get _fontFamily {
    // Example: replace with provider or localization service
    if(globalNavigatorKey.currentContext != null){

      final locale = EasyLocalization.of(globalNavigatorKey.currentContext!)?.locale;

      if (locale?.languageCode == 'ar') {
        return 'Almarai'; // Arabic font
      }
      return 'Almarai'; // Default font for English or others
    }
    else{
      return 'Almarai'; // Default font for English or others
    }
  }

  static TextStyle get  bold => TextStyle(
      color: AppColors.black,
      fontFamily: _fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.5
  );

  static TextStyle get semiBold =>  TextStyle(
      color: AppColors.black,
      fontFamily: _fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.5
  );

  static TextStyle get medium =>  TextStyle(
      color: AppColors.black,
      fontFamily: _fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5
  );

  static TextStyle get regular =>  TextStyle(
    color: AppColors.black,
    fontFamily: _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
      height: 1.5
  );

  static TextStyle get light => TextStyle(
    color: AppColors.black,
    fontFamily: _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w300,
      height: 1.5
  );

}