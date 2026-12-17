import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/widgets/App_button.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../../../core/values/localization/local_keys.dart';
import '../../controllers/home_controller.dart';

class CompleteDataProgressWidget extends GetView<HomeController> {
  const CompleteDataProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.blueBgCoLor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: LocalKeys.kApplyNow.tr,
                  style: AppTextStyles.english19w600,
                ),
                const Gap(4),
                AppText(
                  text: LocalKeys.kCompleteProfileMessage.tr,
                  style: AppTextStyles.englishRegular14,
                  noMaxLinesLimit: true,
                ),
                const Gap(8),
                AppButton(
                  text: LocalKeys.kEditProfile.tr,
                  onPressed: controller.navigateToEditProfile,
                  width: 100.w,
                  height: 40.h,
                  textStyle: AppTextStyles.englishSemiBold13White,
                ),
              ],
            ),
          ),
          const Gap(16),

          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 60.spMin,
                width: 60.spMin,
                child: CircularProgressIndicator(
                  value: 0.25,
                  strokeWidth: 10.w,
                  color: AppColors.yellowColor,
                  backgroundColor: AppColors.whiteText,
                  strokeCap: StrokeCap.round,
                ),
              ),
              AppText(
                text: "${(0.25 * 100).toInt().toString()}%",
                style: AppTextStyles.englishBold16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
