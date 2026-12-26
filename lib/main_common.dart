import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'app/core/values/app_colors.dart';
import 'app/data/services/language_service.dart';
import 'app/data/services/reminder_notification_service.dart';
import 'app/data/services/secure_storage_service.dart';
import 'my_app.dart';

Future<void> mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  // if (!UniversalPlatform.isWeb) {
  //   if (!kReleaseMode) {
  //     FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);
  //   } else {
  //     FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
  //   }
  //   FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  // }
  await ScreenUtil.ensureScreenSize();

  // Configure system UI to show status bar
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
  );

  // Set system UI overlay style for status bar
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.scaffoldBackground,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
  await initServices();

  runApp(const MyApp());

  // After the first frame, so translations are loaded and the permission
  // dialog does not hold back startup.
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => unawaited(Get.find<ReminderNotificationService>().sync()),
  );
}

Future<void> initServices() async {
  Get.put<SecureStorageService>(SecureStorageService());
  Get.put<LanguageService>(LanguageService());
  Get.put<ReminderNotificationService>(ReminderNotificationService());
}
