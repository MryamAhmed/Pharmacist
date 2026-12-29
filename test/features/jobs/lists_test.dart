import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/values/localization/test_keys.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';
import 'package:job_finder/app/data/models/jobs_list_model.dart';
import 'package:job_finder/app/data/models/notification.dart';
import 'package:job_finder/app/data/models/profile_model.dart';
import 'package:job_finder/app/data/providers/jobs_provider.dart';
import 'package:job_finder/app/data/providers/notifications_provider.dart';
import 'package:job_finder/app/data/services/auth_service.dart';
import 'package:job_finder/app/modules/home_modules/home/controllers/home_controller.dart';
import 'package:job_finder/app/modules/home_modules/home/views/home_view.dart';
import 'package:job_finder/app/modules/home_modules/home/views/widgets/complete_data_progress_widget.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/job_search_controller.dart';
import 'package:job_finder/app/modules/home_modules/saved_jobs/controllers/saved_jobs_controller.dart';
import 'package:job_finder/app/modules/home_modules/saved_jobs/views/saved_jobs_view.dart';
import 'package:job_finder/app/modules/notifications/controllers/notifications_controller.dart';
import 'package:job_finder/app/modules/notifications/views/notifications_view.dart';

import '../../helpers/jobs_fakes.dart';

Future<T> _fail<T>() => Future<T>.error(ApiException('server down'));

final _retry = find.byKey(const Key(TestKeys.retryButton));

void main() {
  late FakeJobsProvider provider;

  setUp(() {
    setUpJobsTest();
    provider = FakeJobsProvider();
    Get.put<JobsProvider>(provider);
  });
  tearDown(resetJobsTest);

  group('Home', () {
    late FakeAuthService auth;

    setUp(() {
      auth = FakeAuthService();
      Get.put<AuthService>(auth);
    });

    testWidgets('a failed load shows Retry, not "no jobs"', (tester) async {
      provider.onList = _fail;
      Get.put(HomeController());
      await pumpApp(tester, const Scaffold(body: HomeView()));
      await tester.pumpAndSettle();

      expect(_retry, findsOneWidget);
      expect(find.text(tr(LocalKeys.kNoJobsFound)), findsNothing);

      provider.onList = () async => ok(jobs(['1']));
      await tester.tap(_retry);
      await tester.pumpAndSettle();
      expect(_retry, findsNothing);
      expect(find.text('Job 1'), findsOneWidget);
    });

    testWidgets('the completion card waits for the profile', (tester) async {
      // The test font is much wider than DM Sans; keep the card's button fit.
      tester.platformDispatcher.textScaleFactorTestValue = 0.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      Get.put(HomeController());
      await pumpApp(tester, const Scaffold(body: HomeView()));
      await tester.pumpAndSettle();
      expect(find.byType(CompleteDataProgressWidget), findsNothing);

      auth.profileDetailsModel = ProfileModel(
        doctor: null,
        education: null,
        workExperience: const [],
        certificates: const [],
        skills: const [],
      );
      auth.update(['profileCompletion']);
      await tester.pump();
      expect(find.byType(CompleteDataProgressWidget), findsOneWidget);
    });

    testWidgets('pull to refresh reloads jobs and profile', (tester) async {
      Get.put(HomeController());
      await pumpApp(tester, const Scaffold(body: HomeView()));
      await tester.pumpAndSettle();
      final listCalls = provider.listCalls;
      final profileCalls = auth.profileCalls;

      await tester.fling(find.byType(HomeView), const Offset(0, 500), 1000);
      await tester.pumpAndSettle();

      expect(provider.listCalls, listCalls + 1);
      expect(auth.profileCalls, profileCalls + 1);
    });
  });

  group('Saved', () {
    testWidgets('a failed load shows Retry and pull to refresh recovers', (
      tester,
    ) async {
      provider.onSaved = _fail;
      Get.put(SavedJobsController());
      await pumpApp(tester, const Scaffold(body: SavedJobsView()));
      await tester.pumpAndSettle();
      expect(_retry, findsOneWidget);
      expect(find.text(tr(LocalKeys.kNoSavings)), findsNothing);

      provider.onSaved = () async => ok(jobs(['1'], saved: true));
      await tester.fling(find.byType(SavedJobsView), const Offset(0, 500), 1000);
      await tester.pumpAndSettle();
      expect(_retry, findsNothing);
      expect(find.text('Job 1'), findsOneWidget);
    });

    test('a reload does not bring back a job being unsaved', () async {
      provider.onSaved = () async => ok(jobs(['1', '2'], saved: true));
      final controller = Get.put(SavedJobsController());
      await pumpEventQueue();
      final toggle = Completer<ApiResponse<void>>();
      provider.onToggle = () => toggle.future;

      final unsave = controller.unSaveJob(controller.jobsList!.data!.first);
      await controller.getSavedJobs(silent: true);
      expect(controller.jobsList!.data!.map((j) => j.id), ['2']);

      // The request fails: the card comes back into the reloaded list.
      toggle.completeError(ApiException('no'));
      await unsave;
      expect(controller.jobsList!.data!.map((j) => j.id), ['1', '2']);
    });
  });

  group('Search', () {
    test('a failed search drops the results of the old filter', () async {
      provider.onList = () async => ok(jobs(['1']));
      final controller = Get.put(JobSearchController());
      await pumpEventQueue();

      provider.onList = _fail;
      await controller.getJobs();

      expect(controller.jobsList, isNull);
      expect(controller.loadFailed, isTrue);
    });

    test('a failed pull to refresh keeps the list', () async {
      provider.onList = () async => ok(jobs(['1']));
      final controller = Get.put(JobSearchController());
      await pumpEventQueue();

      provider.onList = _fail;
      await controller.getJobs(showLoader: false);

      expect(controller.jobsList!.data, hasLength(1));
    });

    test('an older response does not overwrite a newer one', () async {
      final controller = Get.put(JobSearchController());
      await pumpEventQueue();
      final slow = Completer<ApiResponse<PharmacyJobsList>>();
      provider.onList = () => slow.future;
      final first = controller.getJobs();
      provider.onList = () async => ok(jobs(['new']));
      await controller.getJobs();

      slow.complete(ok(jobs(['old'])));
      await first;

      expect(controller.jobsList!.data!.single.id, 'new');
      expect(controller.isLoadingJobs, isFalse);
    });

    test('a running save survives a reload of the list', () async {
      provider.onList = () async => ok(jobs(['1']));
      final controller = Get.put(JobSearchController());
      await pumpEventQueue();
      final toggle = Completer<ApiResponse<void>>();
      provider.onToggle = () => toggle.future;

      final save = controller.toggleSaveJob(controller.jobsList!.data!.single);
      await controller.getJobs();
      expect(controller.jobsList!.data!.single.isSaved, isTrue);

      // A second tap while pending does nothing.
      await controller.toggleSaveJob(controller.jobsList!.data!.single);
      expect(provider.toggleCalls, 1);

      toggle.complete(ok<void>());
      await save;
    });
  });

  group('Notifications', () {
    late FakeNotificationsProvider notifications;

    setUp(() {
      notifications = FakeNotificationsProvider();
      Get.put<NotificationsProvider>(notifications);
    });

    testWidgets('a failed load shows the reason and Retry', (tester) async {
      notifications.onList = _fail;
      Get.put(NotificationsController());
      await pumpApp(tester, const NotificationsView());
      await tester.pumpAndSettle();

      expect(find.text('server down'), findsOneWidget);
      expect(find.text(tr(LocalKeys.kNoNotifications)), findsNothing);

      notifications.onList = () async => ok(NotificationsList(data: []));
      await tester.tap(_retry);
      await tester.pumpAndSettle();
      expect(find.text(tr(LocalKeys.kNoNotifications)), findsOneWidget);
    });

    testWidgets('an empty list can be pulled to refresh', (tester) async {
      Get.put(NotificationsController());
      await pumpApp(tester, const NotificationsView());
      await tester.pumpAndSettle();
      expect(notifications.calls, 1);

      await tester.fling(
        find.text(tr(LocalKeys.kNoNotifications)),
        const Offset(0, 500),
        1000,
      );
      await tester.pumpAndSettle();
      expect(notifications.calls, 2);
    });
  });
}
