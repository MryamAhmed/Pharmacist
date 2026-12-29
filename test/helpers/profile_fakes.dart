import 'dart:async';
import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:job_finder/app/core/values/localization/app_translations.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';
import 'package:job_finder/app/data/models/certificate_model.dart';
import 'package:job_finder/app/data/models/doctor_request_model.dart';
import 'package:job_finder/app/data/models/doctor_response_model.dart';
import 'package:job_finder/app/data/models/education_request_model.dart';
import 'package:job_finder/app/data/models/education_response_model.dart';
import 'package:job_finder/app/data/models/experience_request_model.dart';
import 'package:job_finder/app/data/models/experience_response_model.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/models/profile_model.dart';
import 'package:job_finder/app/data/models/skill_model.dart';
import 'package:job_finder/app/data/providers/auth_provider.dart';
import 'package:job_finder/app/data/providers/education_provider.dart';
import 'package:job_finder/app/data/providers/job_experience_provider.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/data/providers/skills_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/internet_connectivity_service.dart';
import 'package:job_finder/app/data/services/language_service.dart';
import 'package:job_finder/app/data/services/secure_storage_service.dart';
import 'package:job_finder/app/modules/edit_profile_modules/shared/lookup_cache.dart';

class FakeStorage extends GetxService implements SecureStorageService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeConnectivity extends GetxService
    implements InternetConnectivityService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeLanguage extends GetxController implements LanguageService {
  @override
  Locale get currentLocale => const Locale('en');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ApiResponse<T> ok<T>([T? data]) =>
    ApiResponse<T>(message: 'Saved', success: true, data: data);

LookupResponseModelList lookups(Map<int, String> items) =>
    LookupResponseModelList(
      data: [
        for (final e in items.entries)
          LookupResponseModel(id: e.key, name: e.value),
      ],
    );

class FakeAuthProvider extends AuthProvider {
  ProfileModel? profile;
  int calls = 0;

  @override
  Future<void> onInit() async {}

  @override
  Future<ApiResponse<ProfileModel>> getUserData() async {
    calls++;
    if (profile == null) throw Exception('offline');
    return ok(profile);
  }
}

class FakeProfileProvider extends ProfileProvider {
  bool citiesFail = false;
  final Map<int, Completer<ApiResponse<LookupResponseModelList>>> areas = {};
  final List<DoctorRequestModel> savedDetails = [];
  final List<List<CertificateModel>> savedCertificates = [];

  /// When set, saving waits for it.
  Completer<ApiResponse<void>>? saving;

  @override
  Future<void> onInit() async {}

  @override
  Future<ApiResponse<LookupResponseModelList>> getNationalities() async =>
      ok(lookups({1: 'Egyptian'}));

  @override
  Future<ApiResponse<LookupResponseModelList>> getCities() async {
    if (citiesFail) throw Exception('offline');
    return ok(lookups({1: 'Cairo', 2: 'Giza'}));
  }

  @override
  Future<ApiResponse<LookupResponseModelList>> getAreas(int cityId) =>
      areas[cityId]?.future ??
      Future.value(ok(lookups({cityId * 10: 'Area of $cityId'})));

  @override
  Future<ApiResponse<void>> updateDoctorDetails({
    required DoctorRequestModel doctorRequestModel,
  }) {
    savedDetails.add(doctorRequestModel);
    return saving?.future ?? Future.value(ok());
  }

  @override
  Future<ApiResponse<void>> updateCertificates({
    required List<CertificateModel> certificatesList,
  }) {
    savedCertificates.add(List.of(certificatesList));
    return saving?.future ?? Future.value(ok());
  }
}

class FakeEducationProvider extends EducationProvider {
  bool universitiesFail = false;
  final Map<int, Completer<ApiResponse<LookupResponseModelList>>> faculties =
      {};
  final List<EducationRequestModel> saved = [];

  @override
  Future<void> onInit() async {}

  @override
  Future<ApiResponse<LookupResponseModelList>> getUniversities() async {
    if (universitiesFail) throw Exception('offline');
    return ok(lookups({1: 'Cairo University', 2: 'Alex University'}));
  }

  @override
  Future<ApiResponse<LookupResponseModelList>> getFaculties(int universityId) =>
      faculties[universityId]?.future ??
      Future.value(ok(lookups({universityId * 10: 'Pharmacy'})));

  @override
  Future<ApiResponse<LookupResponseModelList>> getDegrees() async =>
      ok(lookups({1: 'Bachelor'}));

  @override
  Future<ApiResponse<LookupResponseModelList>> getGraduationLevels() async =>
      ok(lookups({1: 'Good'}));

  @override
  Future<ApiResponse<void>> updateEducationDetails({
    required EducationRequestModel educationModel,
  }) async {
    saved.add(educationModel);
    return ok();
  }
}

class FakeSkillsProvider extends SkillsProvider {
  bool listFails = false;
  Object? addError;
  Completer<ApiResponse<SkillModel>>? adding;
  int addCalls = 0;
  final List<List<SkillModel>> saved = [];

  @override
  Future<void> onInit() async {}

  @override
  Future<ApiResponse<SkillsResponseModelList>> getSkills() async {
    if (listFails) throw Exception('offline');
    return ok(
      SkillsResponseModelList(
        data: [SkillModel(id: '1', keyword: 'Sales')],
      ),
    );
  }

  @override
  Future<ApiResponse<SkillModel>> addSkill(SkillModel skill) async {
    addCalls++;
    if (addError != null) throw addError!;
    return adding!.future;
  }

  @override
  Future<ApiResponse<void>> updateSkills({
    required List<SkillModel> skillsList,
  }) async {
    saved.add(List.of(skillsList));
    return ok();
  }
}

class FakeExperienceProvider extends JobExperienceProvider {
  Object? error;
  final List<List<ExperienceRequestModel>> saved = [];

  @override
  Future<void> onInit() async {}

  @override
  Future<ApiResponse<void>> updateJobExperience({
    required List<ExperienceRequestModel> experiencesList,
  }) async {
    saved.add(experiencesList);
    if (error != null) throw error!;
    return ok();
  }
}

class FakeFilePicker extends FilePicker {
  PlatformFile? result;
  FileType? type;
  List<String>? extensions;

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    bool allowCompression = false,
    int compressionQuality = 0,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
    bool readSequential = false,
  }) async {
    this.type = type;
    extensions = allowedExtensions;
    return result == null ? null : FilePickerResult([result!]);
  }
}

String dataUrl(String text) =>
    'data:application/pdf;base64,${base64Encode(utf8.encode(text))}';

ExperienceResponseModel experience(
  String title, {
  String start = '2020-01-15T00:00:00',
  String end = '2021-03-20T00:00:00',
  bool current = false,
}) => ExperienceResponseModel(
  pharmacyName: '$title pharmacy',
  jobTitle: title,
  startDate: start,
  endDate: current ? null : end,
  isCurrent: current,
);

CertificateModel certificate(String name) => CertificateModel(
  id: name,
  name: name,
  file: dataUrl(name),
  date: '2022-05-01T00:00:00',
);

ProfileModel profile({
  List<ExperienceResponseModel> experiences = const [],
  List<CertificateModel> certificates = const [],
  List<SkillModel> skills = const [],
  String? picture,
}) => ProfileModel(
  doctor: DoctorResponseModel(
    nationality: 'Egyptian',
    nationalityId: 1,
    profilePicture: picture,
    dateOfBirth: '1990-01-01',
    gender: 'Male',
    idNumber: '12345678901234',
    phoneNumber: '01000000000',
    city: 'Cairo',
    cityId: 1,
    preferredWorkArea: 'Area of 1',
    preferredWorkAreaId: 10,
    languages: const ['English'],
    userName: 'Test User',
    yearsOfExperience: 3,
  ),
  education: EducationResponseModel(
    university: 'Cairo University',
    faculty: 'Pharmacy',
    degree: 'Bachelor',
    specification: 'Clinical',
    graduationYear: 2015,
    graduationLevel: 'Good',
    universityId: 1,
    facultyId: 10,
    degreeId: 1,
    graduationLevelId: 1,
  ),
  workExperience: experiences,
  certificates: certificates,
  skills: skills,
);

class Fakes {
  final auth = FakeAuthProvider();
  final profileProvider = FakeProfileProvider();
  final education = FakeEducationProvider();
  final skills = FakeSkillsProvider();
  final experience = FakeExperienceProvider();
  late final AuthService authService;
}

/// Registers every fake, with [loaded] as the already loaded profile.
Fakes setUpFakes({ProfileModel? loaded}) {
  // Loaded by the app's localization delegates; unit tests need it too.
  initializeDateFormatting('en');
  Get.testMode = true;
  LookupCache.clear();
  Get.put<SecureStorageService>(FakeStorage());
  Get.put<InternetConnectivityService>(FakeConnectivity());
  Get.put<LanguageService>(FakeLanguage());
  final fakes = Fakes();
  Get.put<AuthProvider>(fakes.auth);
  Get.put<ProfileProvider>(fakes.profileProvider);
  Get.put<EducationProvider>(fakes.education);
  Get.put<SkillsProvider>(fakes.skills);
  Get.put<JobExperienceProvider>(fakes.experience);
  fakes.authService = Get.put(AuthService())..profileDetailsModel = loaded;
  return fakes;
}

/// Shows a start page, then opens [screen] on top of it.
Future<void> openScreen(WidgetTester tester, Widget screen) async {
  // Wider than a phone: the test font is far wider than DM Sans.
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(800, 1600),
      builder: (_, __) => GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('en'),
        supportedLocales: AppTranslations.supportedLocales,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const Scaffold(body: Text('start page')),
      ),
    ),
  );
  unawaited(Get.to(() => screen));
  await tester.pumpAndSettle();
}
