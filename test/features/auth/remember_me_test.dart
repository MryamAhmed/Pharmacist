/// QA-30 ("Remember me") and QA-59 (one Login screen, disposed with it).
library;

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';
import 'package:job_finder/app/routes/app_pages.dart';
import 'package:job_finder/app/routes/go_to_login.dart';

void main() {
  test('an unchecked "Remember me" does not survive a restart', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final storage = SecureStorageService();

    await storage.setJWTAccessTokenToSecureStorage(jwtAccessToken: 'kept');
    expect(
      await SecureStorageService().getJWTAccessTokenFromSecureStorage(),
      'kept',
    );

    await storage.setJWTAccessTokenToSecureStorage(
      jwtAccessToken: 'session',
      persist: false,
    );
    expect(await storage.getJWTAccessTokenFromSecureStorage(), 'session');
    // A new instance stands for the next app start.
    expect(
      await SecureStorageService().getJWTAccessTokenFromSecureStorage(),
      isNull,
    );

    await storage.deleteJWTAccessTokenFromSecureStorage();
    expect(await storage.getJWTAccessTokenFromSecureStorage(), isNull);
  });

  testWidgets('going to Login reuses the screen already open', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: Routes.LOGIN,
        getPages: [
          GetPage(
            name: Routes.LOGIN,
            page: () => const Scaffold(body: Text('login')),
          ),
          GetPage(name: Routes.REGISTER, page: () => const Scaffold()),
        ],
      ),
    );
    Get.toNamed(Routes.REGISTER);
    await tester.pumpAndSettle();

    goToLogin();
    await tester.pumpAndSettle();

    expect(Get.currentRoute, Routes.LOGIN);
    expect(Get.key.currentState!.canPop(), isFalse);
    expect(find.text('login'), findsOneWidget);
    Get.reset();
  });
}
