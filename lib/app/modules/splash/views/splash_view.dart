import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/values/localization/test_keys.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';
import 'package:upgrader/upgrader.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/values/app_constants.dart';
import '../../../core/values/app_text_style.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      onIgnore: () {
        controller.navigateAfterSplash();
        return true;
      },
      onLater: () {
        controller.navigateAfterSplash();
        return true;
      },
      upgrader: Upgrader(
        willDisplayUpgrade: controller.willDisplayUpgrade,
        debugLogging: appFlavor == AppConstants.devFlavor ? true : false,
        debugDisplayAlways: appFlavor == AppConstants.devFlavor ? true : false,
        languageCode: Get.locale?.languageCode,
        messages: UpgraderMessages(code: Get.locale?.languageCode),
        durationUntilAlertAgain: const Duration(seconds: 1),
      ),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(AppPadding.p32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Assets.images.backgrounds.splashImage.svg(
                  height: 301.h,
                  width: 311.w,
                  fit: BoxFit.cover,
                ),
              ),
              const Gap(44),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: LocalKeys.kFindYour.tr,
                    style: AppTextStyles.englishBold40,
                  ),
                  AppText(
                    text: LocalKeys.kFDreamJob.tr,
                    style: AppTextStyles.englishBold40PrimaryColor,
                  ),
                  AppText(
                    text: LocalKeys.kHere.tr,
                    style: AppTextStyles.englishBold40,
                  ),
                ],
              ),
              const Gap(12),
              AppText(
                key: const Key(TestKeys.splashDescription),
                text: LocalKeys.kSplashDescription.tr,
                style: AppTextStyles.englishRegular14BlueGray,
                noMaxLinesLimit: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
