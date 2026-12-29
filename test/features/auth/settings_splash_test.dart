import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/app_translations.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/data/providers/auth_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/reminder_notification_service.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';
import 'package:job_finder/app/modules/settings/controllers/settings_controller.dart';
import 'package:job_finder/app/modules/splash/controllers/splash_controller.dart';
import 'package:job_finder/app/modules/splash/views/splash_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';

import '../../helpers/auth_fakes.dart';

class _FakeSplashController extends GetxController implements SplashController {
  int navigations = 0;

  @override
  Future<void> navigateAfterSplash() async => navigations++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeStorage extends GetxService implements SecureStorageService {
  @override
  Future<void> deleteJWTAccessTokenFromSecureStorage() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  testWidgets('"Update now" moves on from the splash screen', (tester) async {
    final controller =
        Get.put<SplashController>(_FakeSplashController())
            as _FakeSplashController;
    late UpgradeAlert alert;
    await tester.pumpWidget(
      testApp(
        Builder(
          builder: (context) {
            // Built but not mounted: mounting would ask the app store.
            alert = const SplashView().build(context) as UpgradeAlert;
            return const SizedBox();
          },
        ),
      ),
    );

    // True: the upgrader still opens the store.
    expect(alert.onUpdate!(), isTrue);
    expect(controller.navigations, 1);
  });

  group('notification switch', () {
    test('is off when the system blocks notifications', () async {
      final reminders = FakeReminderService()..allowed = false;
      final controller = SettingsController(reminderServiceTest: reminders);

      await controller.loadNotificationsSetting();

      expect(controller.showNotifications, isFalse);
    });

    testWidgets('goes back off, with a reason, when still blocked', (
      tester,
    ) async {
      await pumpWithSnackbars(tester, const SizedBox());
      final reminders = FakeReminderService()..allowed = false;
      final controller = SettingsController(reminderServiceTest: reminders);

      await controller.switchNotifications(true);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(controller.showNotifications, isFalse);
      expect(
        message(
          AppTranslations().keys['en']![LocalKeys.kNotificationsBlocked]!,
        ),
        findsOneWidget,
      );
      await dismissSnackbars(tester);
    });
  });

  group('reminders and signing out', () {
    final scheduled = <int>{};

    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      AndroidFlutterLocalNotificationsPlugin.registerWith();
      SharedPreferences.setMockInitialValues({});
      scheduled.clear();
      binding.defaultBinaryMessenger
        ..setMockMethodCallHandler(
          const MethodChannel('dexterous.com/flutter/local_notifications'),
          (call) async {
            final args = call.arguments;
            if (call.method == 'zonedSchedule') {
              scheduled.add((args as Map)['id'] as int);
            }
            if (call.method == 'cancel') {
              scheduled.remove(args is Map ? args['id'] : args);
            }
            return call.method == 'zonedSchedule' || call.method == 'cancel'
                ? null
                : true;
          },
        )
        ..setMockMethodCallHandler(
          const MethodChannel('flutter_timezone'),
          (_) async => 'Africa/Cairo',
        );
    });
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('stop on sign out, stay stopped, and return on sign in', () async {
      final service = ReminderNotificationService();
      await service.sync();
      expect(scheduled, hasLength(3));

      await service.pause();
      expect(scheduled, isEmpty);
      // The next app start must not bring them back.
      await service.sync();
      expect(scheduled, isEmpty);
      expect(await service.isEnabled(), isTrue);

      await service.resume();
      expect(scheduled, hasLength(3));
    });

    test('logging out cancels them', () async {
      final service = Get.put(ReminderNotificationService());
      await service.sync();
      Get.put<AuthProvider>(FakeAuthProvider());
      Get.put<SecureStorageService>(_FakeStorage());
      final auth = AuthService();
      // Already on the login route, so no navigation is attempted.
      Get.routing.current = '/login';

      await auth.logout();

      expect(scheduled, isEmpty);
    });
  });
}
