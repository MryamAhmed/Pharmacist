import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/values/localization/route_parameters.dart';
import 'package:job_finder/app/core/values/localization/test_keys.dart';
import 'package:job_finder/app/core/widgets/App_button.dart';
import 'package:job_finder/app/core/widgets/dialogs/success_dialog.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';
import 'package:job_finder/app/data/models/job_details_response_model.dart';
import 'package:job_finder/app/data/providers/job_details_provider.dart';
import 'package:job_finder/app/data/providers/jobs_provider.dart';
import 'package:job_finder/app/modules/job_details/controllers/job_details_controller.dart';
import 'package:job_finder/app/modules/job_details/views/job_details_view.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/apply_job_bottom_sheet.dart';

import '../../helpers/jobs_fakes.dart';

void main() {
  late FakeJobsProvider jobsProvider;
  late FakeJobDetailsProvider provider;

  setUp(() {
    setUpJobsTest();
    jobsProvider = FakeJobsProvider();
    provider = FakeJobDetailsProvider();
    Get.put<JobsProvider>(jobsProvider);
    Get.put<JobDetailsProvider>(provider);
  });
  tearDown(resetJobsTest);

  Future<JobDetailsController> open(WidgetTester tester) async {
    await pumpApp(tester, const Scaffold(body: Text('home')));
    Get.to(
      () => const JobDetailsView(),
      arguments: {RouteParameters.jobId: '1'},
      binding: BindingsBuilder(() => Get.lazyPut(() => JobDetailsController())),
    );
    // Not pumpAndSettle: a pending request shows an endless loader.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    return Get.find<JobDetailsController>();
  }

  AppButton button(WidgetTester tester, String key) =>
      tester.widget(find.widgetWithText(AppButton, tr(key)));

  Future<void> openSheet(WidgetTester tester) async {
    await tester.tap(find.text(tr(LocalKeys.kApplyNow)));
    await tester.pumpAndSettle();
  }

  Finder sheetApply() => find.descendant(
    of: find.byType(ApplyJobBottomSheet),
    matching: find.byType(AppButton),
  );

  testWidgets('a failed load shows Retry and blocks applying', (tester) async {
    provider.onDetails = () => Future.error(ApiException('server down'));
    await open(tester);

    expect(find.text('server down'), findsOneWidget);
    expect(button(tester, LocalKeys.kApplyNow).isDisabled, isTrue);

    provider.onDetails = () async => ok(details());
    await tester.tap(find.byKey(const Key(TestKeys.retryButton)));
    await tester.pumpAndSettle();
    expect(find.text('Pharmacist'), findsOneWidget);
    expect(button(tester, LocalKeys.kApplyNow).isDisabled, isFalse);
  });

  testWidgets('empty notes are rejected', (tester) async {
    await open(tester);
    await openSheet(tester);

    await tester.enterText(find.byType(TextFormField), '   ');
    await tester.tap(sheetApply());
    await tester.pump();

    expect(provider.appliedNotes, isEmpty);
    expect(find.text(tr(LocalKeys.kFieldCantBeEmpty)), findsOneWidget);
  });

  testWidgets('applying shows progress, sends once and closes the sheet', (
    tester,
  ) async {
    final request = Completer<ApiResponse<void>>();
    provider.onApply = () => request.future;
    await open(tester);
    await openSheet(tester);
    await tester.enterText(find.byType(TextFormField), 'Hire me');

    await tester.tap(sheetApply());
    await tester.pump();
    expect(tester.widget<AppButton>(sheetApply()).isLoading, isTrue);
    await tester.tap(sheetApply());
    expect(provider.appliedNotes, ['Hire me']);

    Get.snackbar('hello', 'world', duration: const Duration(seconds: 10));
    await tester.pump(const Duration(seconds: 1));
    request.complete(ok<void>());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ApplyJobBottomSheet), findsNothing);
    expect(find.byType(SuccessDialog), findsOneWidget);

    // The dialog closes itself, and only itself, despite the snackbar.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(SuccessDialog), findsNothing);
    expect(find.byType(JobDetailsView), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
  });

  testWidgets('a dismissed success dialog does not pop the screen later', (
    tester,
  ) async {
    await open(tester);
    await openSheet(tester);
    await tester.enterText(find.byType(TextFormField), 'Hire me');
    await tester.tap(sheetApply());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byType(JobDetailsView), findsOneWidget);
  });

  testWidgets('a failure without a reason still says something', (
    tester,
  ) async {
    provider.onApply = () async =>
        ApiResponse(message: '', success: false, data: null);
    await open(tester);
    await openSheet(tester);
    await tester.enterText(find.byType(TextFormField), 'Hire me');
    Get.testMode = false; // Snackbars are skipped in test mode.

    await tester.tap(sheetApply());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text(tr(LocalKeys.kSomethingWentWrong)), findsOneWidget);
    expect(find.byType(ApplyJobBottomSheet), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('loaded details do not undo a pending bookmark', (tester) async {
    final load = Completer<ApiResponse<JobDetailsResponseModel>>();
    final toggle = Completer<ApiResponse<void>>();
    provider.onDetails = () => load.future;
    jobsProvider.onToggle = () => toggle.future;
    final controller = await open(tester);

    final save = controller.toggleSave();
    load.complete(ok(details(isSaved: false)));
    await tester.pump();

    expect(controller.isSaved, isTrue);
    toggle.complete(ok<void>());
    await save;
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.bookmark), findsOneWidget);
  });
}
