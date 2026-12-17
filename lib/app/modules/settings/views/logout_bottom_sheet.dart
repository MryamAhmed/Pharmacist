import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../core/values/app_values.dart';
import '../../../core/widgets/App_button.dart';
import '../controllers/settings_controller.dart';

class LogoutBottomSheet extends GetView<SettingsController> {
  const LogoutBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      constraints: BoxConstraints(
        maxHeight: Get.height * 0.4,
        minHeight: Get.height * 0.2,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteText,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p24,
        vertical: AppPadding.p8,
      ),
      child: Column(
        children: [
          SizedBox(
            width: 35.w,
            child: Divider(
              radius: BorderRadius.circular(8.r),
              color: AppColors.primaryColor,
              thickness: 4,
            ),
          ),
          const Gap(16),
          AppText(
            text: LocalKeys.kLogout.tr,
            style: AppTextStyles.englishBold16,
          ),
          const Gap(8),
          AppText(
            text: LocalKeys.kLogoutConfirmation.tr,
            style: AppTextStyles.englishRegular12,
          ),
          Gap(45.h),
          AppButton(
            text: LocalKeys.kYes.tr,
            onPressed: controller.confirmLogout,
            backgroundColor: AppColors.primaryColor,
          ),
          const Gap(12),
          AppButton(
            text: LocalKeys.kCancel.tr,
            onPressed: controller.onTapCancel,
            borderColor: AppColors.mediumGray,
            hasBorder: true,
            borderWidth: 1,
            backgroundColor: AppColors.whiteText,
            textColor: AppColors.blackText,
            elevation: 0,
          ),
        ],
      ),
    );
  }
}
