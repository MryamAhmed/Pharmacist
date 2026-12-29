import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/legal_content.dart';
import 'package:job_finder/app/core/values/localization/app_translations.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/App_button.dart';
import 'package:job_finder/app/data/models/register_data_model.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/reminder_notification_service.dart';
import 'package:job_finder/app/modules/auth_modules/register/controllers/register_controller.dart';
import 'package:job_finder/app/modules/auth_modules/register/views/register_view.dart';
import 'package:job_finder/app/modules/legal/views/legal_view.dart';
import 'package:job_finder/app/modules/support/views/support_view.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class _FakeAuthService extends GetxController implements AuthService {
  int registerCalls = 0;

  @override
  Future<void> register({
    required RegisterDataModel registerData,
    bool rememberMe = true,
  }) async {
    registerCalls++;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _app(Widget home, {String language = 'en'}) => ScreenUtilInit(
  designSize: const Size(375, 812),
  builder: (_, __) => GetMaterialApp(
    translations: AppTranslations(),
    locale: Locale(language),
    home: home,
  ),
);

void _usePhoneScreen(WidgetTester tester, {double width = 375}) {
  tester.view.physicalSize = Size(width, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  tearDown(Get.reset);

  testWidgets('sign up is blocked until the terms are accepted', (
    tester,
  ) async {
    // Wider than a phone: the test font is far wider than DM Sans.
    _usePhoneScreen(tester, width: 600);
    final auth = _FakeAuthService();
    final controller = Get.put(RegisterController(authServiceTest: auth));
    await tester.pumpWidget(_app(const RegisterView()));
    controller.nameController.text = 'Test User';
    controller.emailController.text = 'user@example.com';
    controller.passwordController.text = 'Passw0rd!123';

    await tester.tap(find.byType(AppButton));
    await tester.pump();

    expect(auth.registerCalls, 0);
    expect(find.text(en(LocalKeys.kMustAcceptTerms)), findsOneWidget);

    await tester.tap(find.byType(Checkbox).last);
    await tester.pump();
    expect(find.text(en(LocalKeys.kMustAcceptTerms)), findsNothing);

    await tester.tap(find.byType(AppButton));
    await tester.pumpAndSettle();
    expect(auth.registerCalls, 1);
  });

  testWidgets('terms and privacy screens show only their own text', (
    tester,
  ) async {
    _usePhoneScreen(tester);
    await tester.pumpWidget(_app(const LegalView.terms()));
    expect(find.text('2. Purpose of the App'), findsOneWidget);
    expect(find.text('1. Data We Collect'), findsNothing);

    await tester.pumpWidget(_app(const LegalView.privacyPolicy()));
    await tester.pumpAndSettle();
    expect(find.text('1. Data We Collect'), findsOneWidget);
    expect(find.text('2. Purpose of the App'), findsNothing);
  });

  testWidgets('legal screens are Arabic when the app is Arabic', (
    tester,
  ) async {
    _usePhoneScreen(tester);
    await tester.pumpWidget(_app(const LegalView.terms(), language: 'ar'));
    await tester.pumpAndSettle();
    final heading = find.text('2. الغرض من التطبيق');
    expect(heading, findsOneWidget);
    expect(Directionality.of(tester.element(heading)), TextDirection.rtl);
    expect(find.text('2. Purpose of the App'), findsNothing);
  });

  test('the Arabic documents have the same layout as the English ones', () {
    List<String> shape(String text) => text
        .trim()
        .split('\n')
        .map(
          (line) => line.startsWith('## ')
              ? 'heading'
              : line.startsWith('• ')
              ? 'bullet'
              : line.isEmpty
              ? 'blank'
              : 'text',
        )
        .toList();

    expect(shape(LegalContent.termsAr), shape(LegalContent.termsEn));
    expect(
      shape(LegalContent.privacyPolicyAr),
      shape(LegalContent.privacyPolicyEn),
    );
  });

  testWidgets('support button is disabled until a number is set', (
    tester,
  ) async {
    _usePhoneScreen(tester);
    await tester.pumpWidget(_app(const SupportView(whatsappNumber: '')));
    expect(tester.widget<AppButton>(find.byType(AppButton)).isDisabled, true);

    await tester.pumpWidget(
      _app(const SupportView(whatsappNumber: '201000000000')),
    );
    await tester.pumpAndSettle();
    expect(tester.widget<AppButton>(find.byType(AppButton)).isDisabled, false);
    expect(find.text('+201000000000'), findsOneWidget);
  });

  test('there are three reminders, six hours apart, with distinct texts', () {
    const reminders = ReminderNotificationService.reminders;
    expect(reminders.map((r) => r.hour), [9, 15, 21]);
    expect(reminders.map((r) => r.id).toSet(), hasLength(3));
    expect(reminders.map((r) => en(r.titleKey)).toSet(), hasLength(3));
    expect(reminders.map((r) => en(r.bodyKey)).toSet(), hasLength(3));
  });

  test('a reminder is scheduled for the next time its hour comes', () {
    tz_data.initializeTimeZones();
    final cairo = tz.getLocation('Africa/Cairo');
    final noon = tz.TZDateTime(cairo, 2027, 1, 31, 12);

    expect(
      ReminderNotificationService.nextInstanceOf(15, noon),
      tz.TZDateTime(cairo, 2027, 1, 31, 15),
    );
    expect(
      ReminderNotificationService.nextInstanceOf(9, noon),
      tz.TZDateTime(cairo, 2027, 2, 1, 9),
    );
  });
}

String en(String key) => AppTranslations().keys['en']![key]!;
