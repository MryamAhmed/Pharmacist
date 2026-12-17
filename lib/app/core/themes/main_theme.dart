import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_finder/app/core/utliz/create_material_color.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';

class MainTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 70.h,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: AppColors.scaffoldBackground,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      primarySwatch: createMaterialColor(AppColors.primaryColor),

      primaryColor: AppColors.primaryColor,
      scaffoldBackgroundColor: AppColors.scaffoldBackground,
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryColor; // Selected
          }
          return AppColors.labelBlackText; // Unselected
        }),
      ),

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
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide.none,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryColor,
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColors.orangeColor,
        inactiveTrackColor: AppColors.mediumGray,
        thumbColor: AppColors.blackText,
        rangeThumbShape: const RoundRangeSliderThumbShape(),
        trackHeight: 2,
        trackShape: GappedSliderTrackShape(),
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStateProperty.all(AppColors.whiteText),
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.primaryColor
              : Colors.transparent;
        }),
        side: const BorderSide(
          color: AppColors.labelBlackText, // unselected border
          width: 1,
        ),
      ),
      switchTheme: SwitchThemeData(
        padding: EdgeInsets.zero,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        trackColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.linearProgressColor;
          }
          return AppColors.mediumGray;
        }),
      ),
    );
  }
}
