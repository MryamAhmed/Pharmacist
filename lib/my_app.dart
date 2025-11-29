import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'app/core/biniding/app_binding.dart';
import 'app/core/themes/main_theme.dart';
import 'app/core/values/localization/app_translations.dart';
import 'app/data/services/language_service.dart';
import 'app/routes/app_pages.dart';
import 'flavors.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return GetMaterialApp(
          title: Flavor.flavorName,
          debugShowCheckedModeBanner: false,
          initialRoute: AppPages.INITIAL,
          getPages: AppPages.routes,
          translations: AppTranslations(),
          initialBinding: AppBinding(),
          locale: Get.find<LanguageService>().currentLocale,
          supportedLocales: AppTranslations.supportedLocales,
          fallbackLocale: AppTranslations.fallbackLocale,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: MainTheme.lightTheme,
        );
      },
    );
  }
}
