import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../gen/fonts.gen.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle englishBold40 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w700,
    fontSize: 40.spMin,
    color: AppColors.blackText,
    height: 1.07,
  );
  static TextStyle englishBold30 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w700,
    fontSize: 30.spMin,
    color: AppColors.blackText,
    height: 1.07,
  );
  static TextStyle englishBold40PrimaryColor = englishBold40.copyWith(
    color: AppColors.primaryColor,
  );

  static TextStyle englishRegular14BlueGray = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w400,
    fontSize: 14.spMin,
    color: AppColors.blueGrayBlackText,
  );
  static TextStyle englishRegular12 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.normal,
    fontSize: 12.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishRegular12LabelBlackColor = englishRegular12.copyWith(
    color: AppColors.labelBlackText,
  );
  static TextStyle englishRegular12PrimaryColor = englishRegular12.copyWith(
    color: AppColors.primaryColor,
  );
  static TextStyle englishSemiBold12 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w500,
    fontSize: 12.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishRegular14 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.normal,
    fontSize: 14.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishRegular16 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.normal,
    fontSize: 16.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishBold14 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.bold,
    fontSize: 14.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishLight10 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 10.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishLight12 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 12.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishLight14 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 14.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishLight16 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 16.spMin,
    color: AppColors.blackText,
  );
}
