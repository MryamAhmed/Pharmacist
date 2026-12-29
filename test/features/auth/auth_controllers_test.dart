import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/data/providers/auth_provider.dart';
import 'package:job_finder/app/data/providers/forget_password_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/modules/auth_modules/forget_password/controllers/confirm_otp_controller.dart';
import 'package:job_finder/app/modules/auth_modules/forget_password/controllers/forget_password_controller.dart';
import 'package:job_finder/app/modules/auth_modules/forget_password/controllers/reset_password_controller.dart';
import 'package:job_finder/app/modules/auth_modules/login/bindings/login_binding.dart';
import 'package:job_finder/app/modules/auth_modules/login/controllers/login_controller.dart';
import 'package:job_finder/app/modules/auth_modules/login/views/login_view.dart';
import 'package:job_finder/app/modules/auth_modules/register/controllers/register_controller.dart';
import 'package:job_finder/app/modules/change_password/controllers/change_password_controller.dart';
import 'package:job_finder/app/modules/change_password/views/change_password_view.dart';
import 'package:job_finder/app/routes/app_pages.dart';
import 'package:job_finder/app/routes/go_to_login.dart';

import '../../helpers/auth_fakes.dart';

/// A mounted form with nothing to reject, so `submit` gets past validation.
Widget _form(GlobalKey<FormState> key) =>
    Form(key: key, child: const SizedBox());

void main() {
  late FakeForgetPasswordProvider forget;
  late FakeAuthProvider auth;

  setUp(() {
    Get.testMode = true;
    forget =
        Get.put<ForgetPasswordProvider>(FakeForgetPasswordProvider())
            as FakeForgetPasswordProvider;
    auth = Get.put<AuthProvider>(FakeAuthProvider()) as FakeAuthProvider;
  });
  tearDown(Get.reset);

  testWidgets('login and sign up send the email and name trimmed', (
    tester,
  ) async {
    final service = Get.put<AuthService>(FakeAuthService()) as FakeAuthService;
    final login = Get.put(LoginController());
    final register = Get.put(RegisterController());
    await tester.pumpWidget(
      testApp(
        Column(children: [_form(login.formKey), _form(register.formKey)]),
      ),
    );

    login.emailController.text = ' user@example.com ';
    login.passwordController.text = ' pass ';
    login.submit();
    register.emailController.text = ' user@example.com ';
    register.nameController.text = '  Test User ';
    register.acceptedTerms = true;
    register.submit();
    await tester.pump();

    expect(service.loginEmail, 'user@example.com');
    expect(service.registered!.email, 'user@example.com');
    expect(service.registered!.fullName, 'Test User');
  });

  testWidgets('a second tap does not send a second reset code', (tester) async {
    final controller = Get.put(ForgetPasswordController());
    await tester.pumpWidget(testApp(_form(controller.formKey)));
    forget.hold = Completer();
    forget.response = rejected('No such user');
    controller.emailController.text = ' user@example.com ';

    controller.submit();
    controller.submit();
    forget.hold!.complete();
    await tester.pump();

    expect(forget.calls, ['forgotPassword']);
    expect(forget.email, 'user@example.com');
  });

  testWidgets('the code is verified once and resent once', (tester) async {
    final controller = Get.put(ConfirmOtpController());
    controller.email = 'user@example.com';
    controller.otpController.text = '123456';
    forget.hold = Completer();
    forget.response = rejected('x');

    controller.submit();
    controller.submit();
    controller.resend();
    controller.resend();
    forget.hold!.complete();
    await tester.pump();

    expect(forget.calls, ['confirmOtp', 'forgotPassword']);
    controller.timer?.cancel();
  });

  testWidgets('a rejected code says why', (tester) async {
    await pumpWithSnackbars(tester, const SizedBox());
    final controller = Get.put(ConfirmOtpController());
    controller.email = 'user@example.com';
    controller.otpController.text = '123456';
    forget.response = rejected('The code is wrong');

    controller.submit();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(message('The code is wrong'), findsOneWidget);
    controller.timer?.cancel();
    await dismissSnackbars(tester);
  });

  testWidgets('reset password sends once and shows the server reason', (
    tester,
  ) async {
    final controller = Get.put(ResetPasswordController());
    await pumpWithSnackbars(tester, _form(controller.formKey));
    forget.hold = Completer();
    forget.error = ApiException('The code expired');

    controller.submit();
    controller.submit();
    forget.hold!.complete();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(forget.calls, ['resetPassword']);
    expect(message('The code expired'), findsOneWidget);
    await dismissSnackbars(tester);
  });

  testWidgets('change password sends once and shows the server reason', (
    tester,
  ) async {
    final controller = Get.put(ChangePasswordController());
    await pumpWithSnackbars(tester, _form(controller.formKey));
    auth.hold = Completer();
    auth.error = ApiException('Current password is wrong');

    controller.submit();
    controller.submit();
    auth.hold!.complete();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(auth.calls, ['changePassword']);
    expect(message('Current password is wrong'), findsOneWidget);
    await dismissSnackbars(tester);
  });

  testWidgets('the password screen closes even with a snackbar open', (
    tester,
  ) async {
    final controller = Get.put(ChangePasswordController());
    await pumpWithSnackbars(tester, const Text('settings'));
    unawaited(Get.to(() => Scaffold(body: _form(controller.formKey))));
    await tester.pumpAndSettle();
    Get.snackbar('Earlier', 'message');
    await tester.pump(const Duration(seconds: 1));

    controller.submit();
    // Two snackbars are queued: the earlier one and the server's answer.
    await dismissSnackbars(tester);
    await dismissSnackbars(tester);

    expect(find.text('settings'), findsOneWidget);
    expect(find.byKey(controller.formKey), findsNothing);
  });

  testWidgets('the current password only has to be filled in', (tester) async {
    useWideScreen(tester);
    final controller = Get.put(ChangePasswordController());
    await tester.pumpWidget(testApp(const ChangePasswordView()));
    controller.oldPasswordController.text = 'weak';
    controller.newPasswordController.text = 'Passw0rd!123';
    controller.confirmPasswordController.text = 'Passw0rd!123';

    expect(controller.formKey.currentState!.validate(), isTrue);
  });

  testWidgets('login survives returning to it from a later screen', (tester) async {
    // As after a password reset: the old Login route is still underneath.
    Get.put<AuthService>(FakeAuthService());
    useWideScreen(tester);
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, __) => GetMaterialApp(
          initialRoute: Routes.LOGIN,
          getPages: [
            GetPage(
              name: Routes.LOGIN,
              page: () => const LoginView(),
              binding: LoginBinding(),
            ),
            GetPage(name: '/reset', page: () => const Scaffold()),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    unawaited(Get.toNamed('/reset'));
    await tester.pumpAndSettle();
    goToLogin();
    await tester.pumpAndSettle();

    // A full rebuild, as a keyboard or rotation would cause.
    tester.view.physicalSize = const Size(700, 1500);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'a@b.com');
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
