import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_values.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/values/app_text_style.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../core/widgets/App_button.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: Get.width,
        height: Get.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.images.backgrounds.onboardingBg.path),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Assets.images.backgrounds.onboarding.image(
                    height: 260.h,
                    width: 260.h,
                  ),
                  const Gap(50),
                  RichText(
                    textAlign: TextAlign.center,

                    text: TextSpan(
                      style: AppTextStyles.englishBold30White,
                      children: [
                        TextSpan(text: LocalKeys.kSearch.tr),
                        TextSpan(
                          text: LocalKeys.kTheRight.tr,
                          style: AppTextStyles.englishLight30White,
                        ),
                        const TextSpan(text: ' '),
                        TextSpan(
                          text: LocalKeys.kOpportunity.tr,
                          style: AppTextStyles.englishBold30White,
                        ),
                        const TextSpan(text: '.'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional.bottomEnd,
              child: Padding(
                padding: const EdgeInsets.all(AppPadding.p24),
                child: AppButton(
                  text: LocalKeys.kGetStarted.tr,
                  onPressed: controller.onGstStarted,
                  backgroundColor: AppColors.whiteText,
                  textColor: AppColors.primaryColor,
                  borderRadius: 150.r,
                  isDisabled: false,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
