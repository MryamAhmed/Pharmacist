import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/values/app_constants.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final upgrader = Upgrader(
      willDisplayUpgrade: controller.willDisplayUpgrade,
      debugLogging: appFlavor == AppConstants.devFlavor ? true : false,
      debugDisplayAlways: appFlavor == AppConstants.devFlavor ? true : false,
      languageCode: Get.locale?.languageCode,
      messages: UpgraderMessages(code: Get.locale?.languageCode),
      durationUntilAlertAgain: const Duration(seconds: 1),
    );
    return UpgradeAlert(
      onIgnore: () {
        controller.navigateAfterSplash();
        return true;
      },
      onLater: () {
        controller.navigateAfterSplash();
        return true;
      },
      // The dialog closes and the store opens; without this the app would
      // still be on the splash screen when the user comes back.
      // A forced update keeps its dialog up, so do not move past it.
      onUpdate: () {
        if (!upgrader.blocked()) controller.navigateAfterSplash();
        return true;
      },
      upgrader: upgrader,
      child: Scaffold(
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.images.backgrounds.splashBg.path),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: GetBuilder<SplashController>(
              id: GetBuilderIDs.imageScale,
              builder: (splashController) => AnimatedScale(
                scale: splashController.imageScale,
                duration: const Duration(
                  milliseconds: 750,
                ), // Animation duration
                curve: Curves.easeOut, // Optional: animation curve
                child: Assets.images.backgrounds.splashImage.image(
                  height: 200.h,
                  width: 200.h,
                ), // Your Image widget
              ),
            ),
          ),
        ),
      ),
    );
  }
}
