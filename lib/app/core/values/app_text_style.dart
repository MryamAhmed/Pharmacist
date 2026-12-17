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
  static TextStyle englishBold40PrimaryColor = englishBold40.copyWith(
    color: AppColors.primaryColor,
  );
  static TextStyle englishBold30 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w700,
    fontSize: 30.spMin,
    color: AppColors.blackText,
    height: 1.07,
  );
  static TextStyle englishBold30White = englishBold30.copyWith(
    color: AppColors.whiteText,
  );
  static TextStyle englishLight30White = englishBold30.copyWith(
    fontWeight: FontWeight.w300,
    color: AppColors.whiteText,
  );
  static TextStyle english22w700 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w700,
    fontSize: 22.spMin,
    color: AppColors.blackText,
  );

  static TextStyle english19w600 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w600,
    fontSize: 19.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishBold16 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w700,
    fontSize: 16.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishMedium16 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w500,
    fontSize: 16.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishMedium16White = englishMedium16.copyWith(
    color: AppColors.whiteText,
  );
  static TextStyle englishRegular16 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.normal,
    fontSize: 16.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishLight16 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 16.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishBold14 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.bold,
    fontSize: 14.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishBold14PrimaryColor = englishBold14.copyWith(
    color: AppColors.primaryColor,
  );

  static TextStyle englishSemiBold14 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w600,
    fontSize: 14.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishRegular14 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.normal,
    fontSize: 14.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishRegular14White = englishRegular14.copyWith(
    color: AppColors.whiteText,
  );
  static TextStyle englishRegular14PrimaryColor = englishRegular14.copyWith(
    color: AppColors.primaryColor,
  );
  static TextStyle englishRegular14BlueGray = englishRegular14.copyWith(
    color: AppColors.blueGrayBlackText,
  );

  static TextStyle englishLight14 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 14.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishSemiBold13White = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w500,
    fontSize: 13.spMin,
    color: AppColors.whiteText,
  );

  static TextStyle englishRegular13 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w500,
    fontSize: 13.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishRegular13Underline = englishRegular13.copyWith(
    decoration: TextDecoration.underline,
  );
  static TextStyle englishBold12 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.bold,
    fontSize: 12.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishSemiBold12 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w500,
    fontSize: 12.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishRegular12 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.normal,
    fontSize: 12.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishRegular12Red = englishRegular12.copyWith(
    color: AppColors.redTextColor,
  );
  static TextStyle englishRegular12LabelBlackColor = englishRegular12.copyWith(
    color: AppColors.labelBlackText,
  );
  static TextStyle englishRegular12PrimaryColor = englishRegular12.copyWith(
    color: AppColors.primaryColor,
  );
  static TextStyle englishRegular12White = englishRegular12.copyWith(
    color: AppColors.whiteText,
  );
  static TextStyle englishRegular12PrimaryColorUnderline =
      englishRegular12PrimaryColor.copyWith(
        decorationColor: AppColors.primaryColor,
        decoration: TextDecoration.underline,
      );

  static TextStyle englishLight12 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 12.spMin,
    color: AppColors.blackText,
  );

  static TextStyle englishSemiBold10 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w600,
    fontSize: 10.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishSemiBold10Gray = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w500,
    fontSize: 10.spMin,
    color: AppColors.labelBlackText,
  );
  static TextStyle englishRegular10 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.normal,
    fontSize: 10.spMin,
    color: AppColors.blackText,
  );
  static TextStyle englishLight10 = TextStyle(
    fontFamily: FontFamily.dMSans,
    fontWeight: FontWeight.w300,
    fontSize: 10.spMin,
    color: AppColors.blackText,
  );
}
