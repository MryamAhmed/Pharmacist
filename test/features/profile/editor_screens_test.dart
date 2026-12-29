import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/values/localization/test_keys.dart';
import 'package:job_finder/app/core/widgets/App_button.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_about_me_data/controllers/edit_about_me_data_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_about_me_data/views/edit_about_me_data_view.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_certificates/controllers/edit_certificates_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_certificates/views/edit_certificates_view.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_education_data/controllers/edit_education_data_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_education_data/views/edit_education_data_view.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_skills/controllers/edit_skills_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_skills/views/edit_skills_view.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_work_experience_data/controllers/edit_work_experience_data_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_work_experience_data/views/edit_work_experience_data_view.dart';
import 'package:job_finder/app/modules/home_modules/profile/controllers/profile_controller.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/profile_view.dart';

import '../../helpers/profile_fakes.dart';

final _saveButton = find.byType(AppButton).last;
final _retry = find.byKey(const Key(TestKeys.retryButton));

void main() {
  tearDown(Get.reset);

  testWidgets('profile shows an error, not an empty profile, when it fails', (
    tester,
  ) async {
    final fakes = setUpFakes();
    Get.put(ProfileController());
    await openScreen(tester, const Scaffold(body: ProfileView()));

    expect(_retry, findsOneWidget);
    expect(find.textContaining('Tap to fill'), findsNothing);

    fakes.auth.profile = profile(
      experiences: [
        experience('First job'),
        experience('Second job', current: true),
      ],
      certificates: [certificate('Cert A'), certificate('Cert B')],
    );
    await tester.tap(_retry);
    await tester.pumpAndSettle();

    expect(_retry, findsNothing);
    expect(find.text('First job'), findsOneWidget);
    expect(find.text('Second job'), findsOneWidget);
    expect(find.text('Jan 2020 - Mar 2021'), findsOneWidget);
    expect(find.text('Jan 2020 - Present'), findsOneWidget);
    expect(find.text('Cert B'), findsOneWidget);
  });

  testWidgets('an editor cannot save before the profile has loaded', (
    tester,
  ) async {
    final fakes = setUpFakes();
    final controller = Get.put(EditEducationDataController());
    await openScreen(tester, const EditEducationDataView());

    expect(_retry, findsOneWidget);
    await tester.tap(_saveButton);
    await controller.onTapSave();
    expect(fakes.education.saved, isEmpty);

    fakes.auth.profile = profile();
    await tester.tap(_retry);
    await tester.pumpAndSettle();
    await tester.tap(_saveButton);
    await tester.pumpAndSettle();

    expect(fakes.education.saved.single.faculty, 10);
    expect(find.text('start page'), findsOneWidget);
  });

  testWidgets('a stale profile is reloaded before it can be edited', (
    tester,
  ) async {
    final fakes = setUpFakes(loaded: profile());
    fakes.authService.profileLoadFailed = true;
    Get.put(EditSkillsController());
    await openScreen(tester, const EditSkillsView());

    expect(fakes.auth.calls, 1);
    expect(_retry, findsOneWidget);
  });

  testWidgets('failed lookups show an error with retry', (tester) async {
    final fakes = setUpFakes(loaded: profile());
    fakes.education.universitiesFail = true;
    Get.put(EditEducationDataController());
    await openScreen(tester, const EditEducationDataView());

    expect(_retry, findsOneWidget);
    fakes.education.universitiesFail = false;
    await tester.tap(_retry);
    await tester.pumpAndSettle();
    expect(find.text('Cairo University'), findsOneWidget);
  });

  testWidgets('about me: failed cities show an error with retry', (
    tester,
  ) async {
    final fakes = setUpFakes(loaded: profile());
    fakes.profileProvider.citiesFail = true;
    final controller = Get.put(EditAboutMeDataController());
    await openScreen(tester, const EditAboutMeDataView());

    expect(_retry, findsOneWidget);
    fakes.profileProvider.citiesFail = false;
    await tester.tap(_retry);
    await tester.pumpAndSettle();
    expect(controller.selectedCity?.id, 1);
    expect(controller.selectedWorkArea?.id, 10);
  });

  testWidgets('an unreadable saved photo is sent back unchanged', (
    tester,
  ) async {
    const url = 'https://example.com/photo.png';
    final fakes = setUpFakes(loaded: profile(picture: url));
    final controller = Get.put(EditAboutMeDataController());
    await openScreen(tester, const EditAboutMeDataView());

    await controller.onTapSave();
    await tester.pumpAndSettle();

    expect(fakes.profileProvider.savedDetails.single.profilePicture, url);
    expect(find.text('start page'), findsOneWidget);
  });

  testWidgets('save runs once and blocks leaving while it runs', (
    tester,
  ) async {
    final fakes = setUpFakes(loaded: profile());
    fakes.profileProvider.saving = Completer();
    final controller = Get.put(EditAboutMeDataController());
    await openScreen(tester, const EditAboutMeDataView());

    unawaited(controller.onTapSave());
    unawaited(controller.onTapSave());
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(fakes.profileProvider.savedDetails, hasLength(1));
    expect(find.byType(EditAboutMeDataView), findsOneWidget);

    fakes.profileProvider.saving!.complete(ok());
    await tester.pumpAndSettle();
    expect(find.text('start page'), findsOneWidget);
  });

  testWidgets('save closes the screen even with a snackbar open', (
    tester,
  ) async {
    setUpFakes(loaded: profile(experiences: [experience('Job')]));
    final controller = Get.put(EditWorkExperienceDataController());
    await openScreen(tester, const EditWorkExperienceDataView());

    Get.snackbar('', 'already open');
    await tester.pump(const Duration(seconds: 1));
    await controller.onTapSave();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    expect(find.text('start page'), findsOneWidget);
  });

  testWidgets('the server reason is shown when a save fails', (tester) async {
    final fakes = setUpFakes(loaded: profile(experiences: [experience('Job')]));
    fakes.experience.error = ApiException('Dates overlap');
    Get.put(EditWorkExperienceDataController());
    await openScreen(tester, const EditWorkExperienceDataView());
    Get.testMode = false; // snackbars are skipped in test mode

    await tester.tap(_saveButton);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Dates overlap'), findsOneWidget);
    expect(find.byType(EditWorkExperienceDataView), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('no skills is explained; no certificates is saved', (
    tester,
  ) async {
    final fakes = setUpFakes(loaded: profile());
    Get.put(EditSkillsController());
    await openScreen(tester, const EditSkillsView());
    Get.testMode = false;

    await tester.tap(_saveButton);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Select at least one skill'), findsOneWidget);
    expect(fakes.skills.saved, isEmpty);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    Get.testMode = true;
    Get.put(EditCertificatesController());
    unawaited(Get.to(() => const EditCertificatesView()));
    await tester.pumpAndSettle();
    Get.testMode = false;
    await tester.tap(_saveButton);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(fakes.profileProvider.savedCertificates, hasLength(1));
    expect(fakes.profileProvider.savedCertificates.single, isEmpty);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('leaving with unsaved changes asks first', (tester) async {
    setUpFakes(loaded: profile());
    final controller = Get.put(EditEducationDataController());
    await openScreen(tester, const EditEducationDataView());

    controller.specializationController.text = 'Industrial';
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Discard your unsaved changes?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(EditEducationDataView), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('start page'), findsOneWidget);
  });

  testWidgets('leaving without changes does not ask', (tester) async {
    setUpFakes(loaded: profile());
    Get.put(EditEducationDataController());
    await openScreen(tester, const EditEducationDataView());

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('start page'), findsOneWidget);
  });
}
