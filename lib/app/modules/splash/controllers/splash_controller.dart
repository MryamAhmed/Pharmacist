import 'dart:async';

import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

import '../../../core/utliz/screen_orientation_util.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../core/values/secure_storage_constant.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/services/secure_storage_service.dart';

class SplashController extends GetxController {
  bool callbackCalled = false;
  double imageScale = 0;
  final SecureStorageService secureStorageService;

  final AuthService authService;

  SplashController({
    AuthService? authServiceTest,
    SecureStorageService? secureStorageServiceTest,
  }) : authService = authServiceTest ?? Get.find<AuthService>(),
       secureStorageService =
           secureStorageServiceTest ?? Get.find<SecureStorageService>();

  @override
  void onInit() {
    super.onInit();
    ScreenOrientationUtil.portraitOnly();
    Future.delayed(const Duration(seconds: 5)).then((_) async {
      if (callbackCalled) {
        return;
      }
      await navigateAfterSplash();
    });
    changeImageScale();
  }

  Future<void> changeImageScale() async {
    await Future.delayed(const Duration(seconds: 2));
    imageScale = 1;
    update([GetBuilderIDs.imageScale]);
  }

  Future<void> navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 2));
    final firstRun = await secureStorageService.checkIfFirst();

    if (firstRun == SecureStorageConstant.trueValue) {
      //await Get.offAllNamed(Routes.ONBOARDING);
    } else {
      authService.onInitApp();
    }
  }

  Future<void> willDisplayUpgrade({
    required bool display,
    String? installedVersion,
    UpgraderVersionInfo? versionInfo,
  }) async {
    callbackCalled = display;
  }
}
