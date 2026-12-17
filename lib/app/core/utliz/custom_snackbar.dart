import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../widgets/app_text.dart';

void showCustomSnackBar({required String title, bool isError = true}) {
  if (Get.testMode || Get.context == null) {
    return;
  }
  Get.snackbar(
    "",
    "",
    maxWidth: Get.width * 0.95,
    margin: const EdgeInsets.symmetric(
      horizontal: AppMargin.m12,
      vertical: AppMargin.m12,
    ),
    padding: EdgeInsets.zero,
    backgroundColor: Colors.transparent,
    snackPosition: SnackPosition.BOTTOM,
    titleText: Container(
      padding: const EdgeInsets.all(AppPadding.p12),
      decoration: BoxDecoration(
        color: isError ? AppColors.errorRed : AppColors.linearProgressColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isError ? Icons.error_outline_rounded : Icons.check_rounded,
              color: AppColors.whiteText,
              size: 20.spMin,
            ),
          ),

          const Gap(10),
          Expanded(
            child: AppText(
              key: Key(title),
              text: title,
              maxLines: 3,
              style: AppTextStyles.englishBold14.copyWith(
                color: AppColors.whiteText,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
