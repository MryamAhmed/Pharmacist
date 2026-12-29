import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/values/localization/app_translations.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';
import 'package:job_finder/app/data/models/doctor_request_model.dart';
import 'package:job_finder/app/data/models/education_request_model.dart';
import 'package:job_finder/app/data/models/experience_request_model.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/models/register_data_model.dart';
import 'package:job_finder/app/data/providers/auth_provider.dart';
import 'package:job_finder/app/data/providers/education_provider.dart';
import 'package:job_finder/app/data/providers/forget_password_provider.dart';
import 'package:job_finder/app/data/providers/job_experience_provider.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/language_service.dart';
import 'package:job_finder/app/data/services/reminder_notification_service.dart';

ApiResponse<T> ok<T>([T? data, String message = 'Done']) =>
    ApiResponse<T>(message: message, success: true, data: data);

ApiResponse<T> rejected<T>(String message) =>
    ApiResponse<T>(message: message, success: false, data: null);

LookupResponseModel item(int id) =>
    LookupResponseModel(id: id, name: 'Item $id');

ApiResponse<LookupResponseModelList> lookups(List<int> ids) =>
    ok(LookupResponseModelList(data: ids.map(item).toList()));

/// Base of the fakes: a server call that can be held open or made to fail.
class FakeProvider extends GetxService {
  // AppProvider declares a Future here.
  @override
  Future<void> onInit() async => super.onInit();

  /// Names of the calls made, in order.
  final List<String> calls = [];

  /// Thrown by every call while set.
  ApiException? error;

  /// While set, calls wait for it before answering.
  Completer<void>? hold;

  Future<T> answer<T>(String name, T Function() result) async {
    calls.add(name);
    final failure = error;
    if (hold != null) await hold!.future;
    if (failure != null) throw failure;
    return result();
  }
}

class FakeAuthProvider extends FakeProvider implements AuthProvider {
  ApiResponse<void> response = ok();

  @override
  Future<ApiResponse<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) => answer('changePassword', () => response);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeForgetPasswordProvider extends FakeProvider
    implements ForgetPasswordProvider {
  ApiResponse<void> response = ok();
  String? email;

  @override
  Future<ApiResponse<void>> forgotPassword({required String email}) {
    this.email = email;
    return answer('forgotPassword', () => response);
  }

  @override
  Future<ApiResponse<void>> confirmOtp({
    required String email,
    required String otp,
  }) => answer('confirmOtp', () => response);

  @override
  Future<ApiResponse<void>> resetPassword({
    required String email,
    required String newPassword,
  }) => answer('resetPassword', () => response);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeEducationProvider extends FakeProvider implements EducationProvider {
  /// Lookups that fail until removed from this set.
  final Set<String> failing = {};

  /// Faculty requests waiting for the test to answer them, by university id.
  final Map<int, Completer<ApiResponse<LookupResponseModelList>>> faculties =
      {};

  Future<ApiResponse<LookupResponseModelList>> _lookup(String name) =>
      answer(name, () {
        if (failing.contains(name)) throw ApiException('offline');
        return lookups([1, 2]);
      });

  @override
  Future<ApiResponse<LookupResponseModelList>> getUniversities() =>
      _lookup('universities');

  @override
  Future<ApiResponse<LookupResponseModelList>> getDegrees() =>
      _lookup('degrees');

  @override
  Future<ApiResponse<LookupResponseModelList>> getGraduationLevels() =>
      _lookup('levels');

  @override
  Future<ApiResponse<LookupResponseModelList>> getFaculties(int universityId) {
    calls.add('faculties $universityId');
    return (faculties[universityId] = Completer()).future;
  }

  @override
  Future<ApiResponse<void>> updateEducationDetails({
    required EducationRequestModel educationModel,
  }) => answer('save', () => ok());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeProfileProvider extends FakeProvider implements ProfileProvider {
  final Set<String> failing = {};
  final Map<int, Completer<ApiResponse<LookupResponseModelList>>> areas = {};

  Future<ApiResponse<LookupResponseModelList>> _lookup(String name) =>
      answer(name, () {
        if (failing.contains(name)) throw ApiException('offline');
        return lookups([1, 2]);
      });

  @override
  Future<ApiResponse<LookupResponseModelList>> getNationalities() =>
      _lookup('nationalities');

  @override
  Future<ApiResponse<LookupResponseModelList>> getCities() => _lookup('cities');

  @override
  Future<ApiResponse<LookupResponseModelList>> getAreas(int cityId) {
    calls.add('areas $cityId');
    return (areas[cityId] = Completer()).future;
  }

  @override
  Future<ApiResponse<void>> updateDoctorDetails({
    required DoctorRequestModel doctorRequestModel,
  }) => answer('save', () => ok());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeJobExperienceProvider extends FakeProvider
    implements JobExperienceProvider {
  List<ExperienceRequestModel> saved = [];

  @override
  Future<ApiResponse<void>> updateJobExperience({
    required List<ExperienceRequestModel> experiencesList,
  }) {
    saved = experiencesList;
    return answer('save', () => ok());
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeAuthService extends GetxController implements AuthService {
  String? loginEmail;
  RegisterDataModel? registered;

  @override
  Future<void> login({
    required String email,
    required String password,
    bool rememberMe = true,
  }) async {
    loginEmail = email;
  }

  @override
  Future<void> register({
    required RegisterDataModel registerData,
    bool rememberMe = true,
  }) async {
    registered = registerData;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeLanguageService extends GetxController implements LanguageService {
  @override
  Locale get currentLocale => const Locale('en');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeReminderService extends GetxService
    implements ReminderNotificationService {
  bool enabled = true;
  bool allowed = true;

  @override
  Future<bool> isEnabled() async => enabled;

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<void> setEnabled(bool value) async => enabled = value;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The app shell, on a screen wide enough for the test font.
Widget testApp(Widget home) => ScreenUtilInit(
  designSize: const Size(375, 812),
  builder: (_, __) => GetMaterialApp(
    translations: AppTranslations(),
    locale: const Locale('en'),
    home: home,
  ),
);

void useWideScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(600, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Shows [body] with snackbars turned on, which test mode would swallow.
Future<void> pumpWithSnackbars(WidgetTester tester, Widget body) async {
  Get.testMode = false;
  addTearDown(() => Get.testMode = true);
  useWideScreen(tester);
  await tester.pumpWidget(testApp(Scaffold(body: body)));
}

/// Lets an open snackbar time out and leave.
Future<void> dismissSnackbars(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpAndSettle();
}

/// The snackbar (or dialog) text keyed with [message].
Finder message(String message) => find.byKey(Key(message));
