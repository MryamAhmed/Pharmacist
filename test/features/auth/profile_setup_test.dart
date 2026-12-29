import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
// The app loads these through its localization delegates.
// ignore: depend_on_referenced_packages
import 'package:intl/date_symbol_data_local.dart';
import 'package:job_finder/app/core/utliz/pick_date_util.dart';
import 'package:job_finder/app/core/values/localization/test_keys.dart';
import 'package:job_finder/app/core/widgets/form_dropdown.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/providers/education_provider.dart';
import 'package:job_finder/app/data/providers/job_experience_provider.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/data/services/language_service.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/complete_user_date_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/education_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/experience_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/profile_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/views/widgets/education_details_widget.dart';

import '../../helpers/auth_fakes.dart';

void main() {
  late FakeEducationProvider education;
  late FakeProfileProvider profile;
  late FakeJobExperienceProvider experience;

  setUpAll(initializeDateFormatting);
  setUp(() {
    Get.testMode = true;
    education =
        Get.put<EducationProvider>(FakeEducationProvider())
            as FakeEducationProvider;
    profile =
        Get.put<ProfileProvider>(FakeProfileProvider()) as FakeProfileProvider;
    experience =
        Get.put<JobExperienceProvider>(FakeJobExperienceProvider())
            as FakeJobExperienceProvider;
    Get.put<AuthService>(FakeAuthService());
    Get.put<LanguageService>(FakeLanguageService());
  });
  tearDown(() {
    PickDateUtil.testResultsQueue = null;
    Get.reset();
  });

  group('experience', () {
    test('no job is marked current until the user says so', () {
      expect(ExperienceDetailsController().currentPosition, isNull);
    });

    test('removing an earlier job keeps the same job current', () {
      final controller = ExperienceDetailsController()
        ..addJob()
        ..addJob()
        ..onChangeCurrentPosition(2, true);
      final current = controller.jobs[2];

      controller.removeJob(0);
      expect(controller.jobs[controller.currentPosition!], same(current));

      controller.removeJob(1);
      expect(controller.currentPosition, isNull);
    });

    testWidgets('dates read as months and are sent as timestamps', (
      tester,
    ) async {
      await tester.pumpWidget(testApp(const SizedBox()));
      final controller = ExperienceDetailsController();
      PickDateUtil.testResultsQueue = [
        DateTime(2020, 1, 15),
        DateTime(2022, 3, 10),
      ];

      controller.pickStartDate(0);
      controller.pickEndDate(0);
      await tester.pump();

      expect(controller.jobs[0].startDateController.text, 'Jan 2020');
      expect(controller.jobs[0].endDateController.text, 'Mar 2022');
      expect(await controller.onTapSave(), isTrue);
      expect(experience.saved.single.startDate, '2020-01-15T00:00:00.000');
      expect(experience.saved.single.endDate, '2022-03-10T00:00:00.000');
    });
  });

  group('education lookups', () {
    test('a failed list can be retried and blocks saving meanwhile', () async {
      education.failing.add('universities');
      final controller = Get.put(EducationDetailsController());
      await Future<void>.delayed(Duration.zero);

      expect(controller.universitiesFailed, isTrue);
      expect(await controller.onTapSave(), isFalse);
      expect(education.calls, isNot(contains('save')));

      education.failing.clear();
      await controller.getUniversities();
      expect(controller.universitiesFailed, isFalse);
      expect(controller.universities!.data, hasLength(2));
    });

    test('a new university drops the old faculties', () async {
      final controller = Get.put(EducationDetailsController());

      controller.onSelectUniversity(item(1));
      education.faculties[1]!.complete(lookups([10]));
      await Future<void>.delayed(Duration.zero);
      controller.onSelectFaculty(controller.faculties!.data!.first);

      controller.onSelectUniversity(item(2));
      expect(controller.faculties, isNull);
      expect(controller.selectedFaculty, isNull);
    });

    test('a late answer for the previous university is ignored', () async {
      final controller = Get.put(EducationDetailsController());

      controller.onSelectUniversity(item(1));
      controller.onSelectUniversity(item(2));
      education.faculties[2]!.complete(lookups([20]));
      education.faculties[1]!.complete(lookups([10]));
      await Future<void>.delayed(Duration.zero);

      expect(controller.faculties!.data!.single.id, 20);
      expect(controller.isLoadingFaculties, isFalse);
    });

    testWidgets('a failed list shows Retry, not an empty list', (tester) async {
      useWideScreen(tester);
      education.failing.add('universities');
      Get.put(EducationDetailsController());
      await tester.pumpWidget(
        testApp(
          const Scaffold(
            body: SingleChildScrollView(child: EducationDetailsWidget()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key(TestKeys.retryButton)), findsOneWidget);

      education.failing.clear();
      await tester.tap(find.byKey(const Key(TestKeys.retryButton)));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key(TestKeys.retryButton)), findsNothing);
    });
  });

  group('profile lookups', () {
    test('a failed list blocks saving', () async {
      profile.failing.add('cities');
      final controller = Get.put(ProfileDetailsController());
      await Future<void>.delayed(Duration.zero);

      expect(controller.citiesFailed, isTrue);
      expect(await controller.onTapSave(), isFalse);
      expect(profile.calls, isNot(contains('save')));
    });

    test('a new city drops the old areas and ignores late ones', () async {
      final controller = Get.put(ProfileDetailsController());

      controller.onSelectCity(item(1));
      controller.onSelectCity(item(2));
      expect(controller.workAreas, isNull);
      profile.areas[2]!.complete(lookups([20]));
      profile.areas[1]!.complete(lookups([10]));
      await Future<void>.delayed(Duration.zero);

      expect(controller.workAreas!.data!.single.id, 20);
    });
  });

  testWidgets('a dropdown follows a cleared selection and a replaced list', (
    tester,
  ) async {
    useWideScreen(tester);
    final formKey = GlobalKey<FormState>();
    final first = item(1);
    Future<void> show(
      List<LookupResponseModel> items,
      LookupResponseModel? value,
    ) => tester.pumpWidget(
      testApp(
        Scaffold(
          body: Form(
            key: formKey,
            child: FormDropdown<LookupResponseModel>(
              items: items,
              initialValue: value,
              itemLabel: (e) => e.name!,
              onChanged: (_) {},
              validator: (e) => e == null ? 'required' : null,
            ),
          ),
        ),
      ),
    );

    await show([first], first);
    await tester.pumpAndSettle();
    expect(find.text('Item 1'), findsOneWidget);

    // The list is replaced while the old value is still selected.
    await show([item(2)], first);
    expect(tester.takeException(), isNull);
    expect(find.text('Item 1'), findsNothing);

    await show([item(2)], null);
    expect(formKey.currentState!.validate(), isFalse);
  });

  testWidgets('Back and Skip do nothing while a step is saving', (
    tester,
  ) async {
    Get.put(ProfileDetailsController());
    Get.put(EducationDetailsController());
    Get.put(ExperienceDetailsController());
    await tester.pumpWidget(testApp(const SizedBox()));
    final controller = CompleteUserDateController()
      ..currentStep = 1
      ..isNextLoading = true;

    controller.goBackStep();
    // Would throw on the unknown route if it navigated.
    controller.skip();

    expect(controller.currentStep, 1);
    expect(tester.takeException(), isNull);
  });
}
