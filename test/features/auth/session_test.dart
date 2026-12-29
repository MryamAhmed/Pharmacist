/// QA-01 and QA-02: a failed profile load keeps the session, and any error
/// body produces a readable message.
library;

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';
import 'package:job_finder/app/data/models/profile_model.dart';
import 'package:job_finder/app/data/providers/auth_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';
import 'package:job_finder/app/routes/app_pages.dart';

import '../../helpers/auth_fakes.dart';

class _FailingProfile extends FakeAuthProvider {
  @override
  Future<ApiResponse<ProfileModel>> getUserData() async =>
      throw ApiException('Server is down');
}

void main() {
  test('any error body gives a message', () {
    expect(ApiException.fromBody({'message': 'No access'}).message, 'No access');
    for (final body in ['<html>502</html>', <String, dynamic>{}, null]) {
      expect(
        ApiException.fromBody(body).message,
        LocalKeys.kSomethingWentWrong,
      );
    }
  });

  testWidgets('a failed profile load keeps the user signed in', (tester) async {
    Get.testMode = true;
    FlutterSecureStorage.setMockInitialValues({});
    final storage = Get.put(SecureStorageService());
    Get.put<AuthProvider>(_FailingProfile());
    final auth = Get.put(AuthService());
    addTearDown(Get.reset);
    await storage.setJWTAccessTokenToSecureStorage(jwtAccessToken: 'token');

    await tester.pumpWidget(
      GetMaterialApp(
        home: const Scaffold(),
        getPages: [
          GetPage(name: Routes.APP_NAVIGATION, page: () => const Scaffold()),
          GetPage(name: Routes.LOGIN, page: () => const Scaffold()),
        ],
      ),
    );
    await auth.onInitApp();
    await tester.pumpAndSettle();

    expect(Get.currentRoute, Routes.APP_NAVIGATION);
    expect(await auth.userIsLoggedIn(), isTrue);
    expect(auth.canEditProfile, isFalse);
  });
}
