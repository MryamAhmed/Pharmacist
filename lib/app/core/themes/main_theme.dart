import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';

class MainTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        foregroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 70.h,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      scaffoldBackgroundColor: AppColors.whiteText,
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: AppTextStyles.englishLight14.copyWith(
          color: AppColors.hintStyleColor,
        ),
        errorStyle: AppTextStyles.englishLight14.copyWith(
          color: AppColors.errorRed,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide.none,
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.errorRed, width: 1),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.borderColor, width: 1),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryColor,
      ),
      timePickerTheme: const TimePickerThemeData(
        dialHandColor: AppColors.primaryColor,
        entryModeIconColor: AppColors.primaryColor,
        hourMinuteColor: AppColors.lightGray,
        hourMinuteTextColor: AppColors.textBlackColor,
        backgroundColor: AppColors.whiteText,
        dayPeriodColor: AppColors.blur200Color,
        dialBackgroundColor: AppColors.navSelectedColorBase,
      ),
    );
  }
}
