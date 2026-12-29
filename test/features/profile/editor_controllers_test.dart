import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/upload_files_util.dart';
import 'package:job_finder/app/data/models/skill_model.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_about_me_data/controllers/edit_about_me_data_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_certificates/controllers/edit_certificates_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_certificates/views/add_certificate_view.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_certificates/views/widgets/certificate_card.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_education_data/controllers/edit_education_data_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_skills/controllers/edit_skills_controller.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_work_experience_data/controllers/edit_work_experience_data_controller.dart';

import '../../helpers/profile_fakes.dart';

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

void main() {
  tearDown(Get.reset);

  group('current position', () {
    Future<EditWorkExperienceDataController> open() async {
      setUpFakes(
        loaded: profile(
          experiences: [
            experience('A'),
            experience('B', current: true),
            experience('C'),
          ],
        ),
      );
      final controller = Get.put(EditWorkExperienceDataController());
      controller.confirm = (_, __) async => true;
      await _settle();
      return controller;
    }

    test('is kept when the current job is not the last one', () async {
      expect((await open()).currentPosition, 1);
    });

    test('follows its job when an earlier one is deleted', () async {
      final controller = await open();
      await controller.removeJob(0);
      expect(controller.currentPosition, 0);
      expect(controller.jobs.first.jobTitleController.text, 'B');
    });

    test('is cleared when the current job is deleted', () async {
      final controller = await open();
      await controller.removeJob(1);
      expect(controller.currentPosition, isNull);
    });

    test('a declined confirmation deletes nothing', () async {
      final controller = await open();
      controller.confirm = (_, __) async => false;
      await controller.removeJob(1);
      expect(controller.jobs, hasLength(3));
    });

    test('dates are formatted in the field only', () async {
      final controller = await open();
      expect(controller.jobs.first.startDateController.text, 'Jan 2020');
      expect(controller.jobs.first.startDate, '2020-01-15T00:00:00');
    });
  });

  testWidgets('the date picker opens on the saved date', (tester) async {
    setUpFakes(loaded: profile(experiences: [experience('A')]));
    final controller = Get.put(EditWorkExperienceDataController());
    await openScreen(tester, const Scaffold());

    controller.pickStartDate(0);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<DatePickerDialog>(find.byType(DatePickerDialog))
          .initialDate,
      DateTime(2020, 1, 15),
    );
  });

  test(
    'changing university drops the old faculties and late answers',
    () async {
      final fakes = setUpFakes(loaded: profile());
      final controller = Get.put(EditEducationDataController());
      await _settle();
      expect(controller.selectedFaculty?.id, 10);

      fakes.education.faculties[2] = Completer();
      fakes.education.faculties[1] = Completer();
      controller.onSelectUniversity(controller.universities!.data!.last);
      expect(controller.faculties, isNull);
      expect(controller.selectedFaculty, isNull);
      expect(controller.canSave, isFalse);

      controller.onSelectUniversity(controller.universities!.data!.first);
      fakes.education.faculties[1]!.complete(ok(lookups({10: 'Pharmacy'})));
      await _settle();
      // The answer for the university that is no longer selected.
      fakes.education.faculties[2]!.complete(ok(lookups({20: 'Other'})));
      await _settle();

      expect(controller.faculties!.data!.single.id, 10);
      expect(controller.selectedFaculty?.id, 10);
    },
  );

  test('changing city drops the old work areas', () async {
    final fakes = setUpFakes(loaded: profile());
    final controller = Get.put(EditAboutMeDataController());
    await _settle();
    expect(controller.selectedWorkArea?.id, 10);

    fakes.profileProvider.areas[2] = Completer();
    controller.onSelectCity(controller.cities!.data!.last);
    expect(controller.workAreas, isNull);
    expect(controller.selectedWorkArea, isNull);
    fakes.profileProvider.areas[2]!.completeError(Exception('offline'));
    await _settle();
    expect(controller.workAreasFailed, isTrue);
  });

  group('certificates', () {
    Future<EditCertificatesController> open() async {
      setUpFakes(
        loaded: profile(
          certificates: [certificate('A'), certificate('B'), certificate('C')],
        ),
      );
      final controller = Get.put(EditCertificatesController());
      await _settle();
      return controller;
    }

    test('each gets its own decoded file', () async {
      final controller = await open();
      final paths = controller.certificateFiles.map((f) => f!.path).toSet();
      expect(paths, hasLength(3));
      expect(controller.certificateFiles.last!.readAsStringSync(), 'C');
    });

    test('a double tap on delete asks once and removes one', () async {
      final controller = await open();
      final answer = Completer<bool>();
      var questions = 0;
      controller.confirm = (_, __) {
        questions++;
        return answer.future;
      };
      final first = controller.certificates.first;
      final removedFile = controller.certificateFiles.first!;

      final one = controller.deleteCertificate(first);
      final two = controller.deleteCertificate(first);
      answer.complete(true);
      await Future.wait([one, two]);

      expect(questions, 1);
      expect(controller.certificates.map((c) => c.name), ['B', 'C']);
      expect(controller.certificateFiles, hasLength(2));
      expect(removedFile.existsSync(), isFalse);
    });

    test('opening the add screen starts from an empty draft', () async {
      final controller = await open();
      controller.certificateNameController.text = 'left over';
      controller.certificateDate = DateTime(2020);
      controller.resetDraft();
      expect(controller.hasDraft, isFalse);
    });
  });

  testWidgets('a double tap on Add adds one certificate, closing one screen', (
    tester,
  ) async {
    setUpFakes(loaded: profile());
    final controller = Get.put(EditCertificatesController());
    await openScreen(tester, const AddCertificateView());

    controller.certificateNameController.text = 'New';
    controller.certificateDateController.text = '1 May, 2022';
    controller.certificateFile = PlatformFile(
      name: 'new.pdf',
      size: 3,
      bytes: Uint8List.fromList([1, 2, 3]),
      path: 'new.pdf',
    );
    await tester.runAsync(() async {
      final one = controller.addCertificate();
      final two = controller.addCertificate();
      await Future.wait([one, two]);
    });
    await tester.pumpAndSettle();

    expect(controller.certificates, hasLength(1));
    expect(find.text('start page'), findsOneWidget);
  });

  testWidgets('a certificate shows its own name, not the generated one', (
    tester,
  ) async {
    setUpFakes();
    final file = await tester.runAsync(
      () => UploadFilesUtils.base64ToFile(dataUrl('x')),
    );
    await openScreen(
      tester,
      Scaffold(
        body: CertificateCard(
          certificate: certificate('Diploma'),
          certificateFile: file,
          onDeleteFile: () {},
        ),
      ),
    );
    expect(find.text('Diploma.pdf'), findsOneWidget);
    expect(find.textContaining('file_'), findsNothing);
  });

  group('skills', () {
    test('adding is guarded against a double tap', () async {
      final fakes = setUpFakes(loaded: profile());
      final controller = Get.put(EditSkillsController());
      await _settle();
      fakes.skills.adding = Completer();

      final one = controller.addSkill('New');
      final two = controller.addSkill('New');
      fakes.skills.adding!.complete(ok(SkillModel(id: '2', keyword: 'New')));
      await Future.wait([one, two]);

      expect(fakes.skills.addCalls, 1);
      expect(controller.selectedSkills.single.id, '2');
    });

    test('a failed list is flagged and blocks adding duplicates', () async {
      final fakes = setUpFakes(loaded: profile());
      fakes.skills.listFails = true;
      final controller = Get.put(EditSkillsController());
      await _settle();
      expect(controller.skillsFailed, isTrue);
      await controller.addSkill('Sales');
      expect(fakes.skills.addCalls, 0);

      fakes.skills.listFails = false;
      await controller.getSkills();
      expect(controller.skillsFailed, isFalse);
    });
  });

  group('uploads', () {
    late FakeFilePicker picker;
    setUp(() {
      Get.testMode = true;
      picker = FakeFilePicker();
      FilePicker.platform = picker;
    });

    PlatformFile file(String name, int megabytes) =>
        PlatformFile(name: name, size: megabytes * 1024 * 1024);

    test('documents are picked with an extension list', () async {
      picker.result = file('a.PDF', 1);
      expect(await UploadFilesUtils.uploadFile(), isNotNull);
      expect(picker.type, FileType.custom);
      expect(picker.extensions, UploadFilesUtils.documentExtensions);
    });

    test('images are picked without one', () async {
      picker.result = file('a.heic', 1);
      expect(await UploadFilesUtils.uploadFile(isImage: true), isNotNull);
      expect(picker.extensions, isNull);
    });

    test('too large or wrong type is rejected', () async {
      picker.result = file('a.pdf', 11);
      expect(await UploadFilesUtils.uploadFile(), isNull);
      picker.result = file('a.exe', 1);
      expect(await UploadFilesUtils.uploadFile(), isNull);
    });
  });

  group('decoding', () {
    test('returns null for a web address or bad data', () async {
      expect(
        await UploadFilesUtils.base64ToFile('https://example.com/a.png'),
        isNull,
      );
      expect(await UploadFilesUtils.base64ToFile('***'), isNull);
    });

    test('only deletes its own files', () async {
      final own = File('${Directory.systemTemp.path}/user_file.txt')
        ..writeAsStringSync('keep');
      addTearDown(own.deleteSync);
      await UploadFilesUtils.deleteTempFile(own);
      expect(own.existsSync(), isTrue);
    });
  });
}
