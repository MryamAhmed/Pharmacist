import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/save_job_mixin.dart';
import 'package:job_finder/app/core/values/localization/app_translations.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';
import 'package:job_finder/app/data/models/job_details_model.dart';
import 'package:job_finder/app/data/models/job_details_response_model.dart';
import 'package:job_finder/app/data/models/job_filter_request_model.dart';
import 'package:job_finder/app/data/models/jobs_list_model.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/models/notification.dart';
import 'package:job_finder/app/data/models/profile_model.dart';
import 'package:job_finder/app/data/providers/job_details_provider.dart';
import 'package:job_finder/app/data/providers/jobs_provider.dart';
import 'package:job_finder/app/data/providers/lookups_provider.dart';
import 'package:job_finder/app/data/providers/notifications_provider.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/internet_connectivity_service.dart';
import 'package:job_finder/app/data/services/language_service.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';

ApiResponse<T> ok<T>([T? data]) =>
    ApiResponse(message: '', success: true, data: data);

PharmacyJobsList jobs(List<String> ids, {bool saved = false}) =>
    PharmacyJobsList(
      data: [
        for (final id in ids)
          PharmacyJobModel(id: id, jobTitle: 'Job $id', isSaved: saved),
      ],
    );

JobDetailsResponseModel details({bool isSaved = false}) =>
    JobDetailsResponseModel(
      job: JobDetailsModel(id: '1', jobTitle: 'Pharmacist', isSaved: isSaved),
    );

LookupResponseModelList lookups(List<int> ids) => LookupResponseModelList(
  data: [for (final id in ids) LookupResponseModel(id: id, name: 'item $id')],
);

/// Every call runs the handler set by the test.
class FakeJobsProvider extends JobsProvider {
  Future<ApiResponse<PharmacyJobsList>> Function() onList = () async =>
      ok(jobs([]));
  Future<ApiResponse<PharmacyJobsList>> Function() onSaved = () async =>
      ok(jobs([]));
  Future<ApiResponse<void>> Function() onToggle = () async => ok<void>();

  int listCalls = 0;
  int savedCalls = 0;
  int toggleCalls = 0;
  JobFilterRequest? lastFilter;

  @override
  Future<ApiResponse<PharmacyJobsList>> getJobsList({
    JobFilterRequest? filter,
  }) {
    listCalls++;
    lastFilter = filter;
    return onList();
  }

  @override
  Future<ApiResponse<PharmacyJobsList>> getSavedJobs() {
    savedCalls++;
    return onSaved();
  }

  @override
  Future<ApiResponse<void>> saveJob({required String jobId}) {
    toggleCalls++;
    return onToggle();
  }

  @override
  Future<ApiResponse<void>> removeSavedJob({required String jobId}) {
    toggleCalls++;
    return onToggle();
  }
}

class FakeJobDetailsProvider extends JobDetailsProvider {
  Future<ApiResponse<JobDetailsResponseModel>> Function() onDetails =
      () async => ok(details());
  Future<ApiResponse<void>> Function() onApply = () async => ok<void>();
  final List<String?> appliedNotes = [];

  @override
  Future<ApiResponse<JobDetailsResponseModel>> getJobDetails({
    required String id,
  }) => onDetails();

  @override
  Future<ApiResponse<void>> applyForJob({
    required String jobId,
    String? notes,
  }) {
    appliedNotes.add(notes);
    return onApply();
  }
}

class FakeNotificationsProvider extends NotificationsProvider {
  Future<ApiResponse<NotificationsList>> Function() onList = () async =>
      ok(NotificationsList(data: []));
  int calls = 0;

  @override
  Future<ApiResponse<NotificationsList>> getNotifications() {
    calls++;
    return onList();
  }
}

class FakeLookupsProvider extends LookupsProvider {
  Future<ApiResponse<LookupResponseModelList>> Function() onJobTypes =
      () async => ok(lookups([1, 2]));
  Future<ApiResponse<LookupResponseModelList>> Function() onPositionLevels =
      () async => ok(lookups([1, 2]));
  Future<ApiResponse<LookupResponseModelList>> Function() onWorkplaces =
      () async => ok(lookups([1, 2]));

  @override
  Future<ApiResponse<LookupResponseModelList>> getJobTypes() => onJobTypes();

  @override
  Future<ApiResponse<LookupResponseModelList>> getPositionLevels() =>
      onPositionLevels();

  @override
  Future<ApiResponse<LookupResponseModelList>> getWorkplaceTypes() =>
      onWorkplaces();
}

class FakeProfileProvider extends ProfileProvider {
  Future<ApiResponse<LookupResponseModelList>> Function() onCities = () async =>
      ok(lookups([1, 2]));

  @override
  Future<ApiResponse<LookupResponseModelList>> getCities() => onCities();
}

class FakeAuthService extends GetxController implements AuthService {
  @override
  ProfileModel? profileDetailsModel;

  @override
  String? userName;

  int profileCalls = 0;

  @override
  Future<bool> getProfileData() async {
    profileCalls++;
    return profileDetailsModel != null;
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

class FakeInternetService extends GetxService
    implements InternetConnectivityService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeStorageService extends GetxService implements SecureStorageService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Call from `setUp`; [resetJobsTest] from `tearDown`.
void setUpJobsTest() {
  Get.testMode = true;
  Get.put<LanguageService>(FakeLanguageService());
  // The provider fakes override every request; these only satisfy the fields.
  Get.put<InternetConnectivityService>(FakeInternetService());
  Get.put<SecureStorageService>(FakeStorageService());
}

void resetJobsTest() {
  SavedJobsSync.pending.clear();
  Get.reset();
}

/// Pumps [home] on a screen wide enough for the (very wide) test font.
Future<void> pumpApp(WidgetTester tester, Widget home) async {
  const size = Size(600, 1000);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: size,
      builder: (_, __) => GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('en'),
        // Loads the date symbols, as in the real app.
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: home,
      ),
    ),
  );
}

String tr(String key) => AppTranslations().keys['en']![key]!;
