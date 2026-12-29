import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/values/localization/test_keys.dart';
import 'package:job_finder/app/core/widgets/App_button.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';
import 'package:job_finder/app/data/models/job_filter_state.dart';
import 'package:job_finder/app/data/models/lookup_response_model.dart';
import 'package:job_finder/app/data/providers/jobs_provider.dart';
import 'package:job_finder/app/data/providers/lookups_provider.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/job_search_controller.dart';
import 'package:job_finder/app/modules/home_modules/job_search/controllers/set_filter_controller.dart';
import 'package:job_finder/app/modules/home_modules/job_search/views/set_filter_view.dart';

import '../../helpers/jobs_fakes.dart';

Future<T> _fail<T>() => Future<T>.error(ApiException('server down'));

void main() {
  late FakeJobsProvider jobsProvider;
  late FakeLookupsProvider lookupsProvider;
  late FakeProfileProvider profileProvider;

  setUp(() {
    setUpJobsTest();
    jobsProvider = FakeJobsProvider();
    lookupsProvider = FakeLookupsProvider();
    profileProvider = FakeProfileProvider();
    Get.put<JobsProvider>(jobsProvider);
    Get.put<LookupsProvider>(lookupsProvider);
    Get.put<ProfileProvider>(profileProvider);
  });
  tearDown(resetJobsTest);

  /// A search screen with a city and a job type already applied.
  Future<JobSearchController> searchWithFilter() async {
    final search = Get.put(JobSearchController());
    search.filter = JobFilterState(
      city: LookupResponseModel(id: 2, name: 'Cairo'),
      jobTypes: [LookupResponseModel(id: 1, name: 'Full time')],
    );
    await pumpEventQueue();
    return search;
  }

  test('a failed lookup keeps the applied selection', () async {
    profileProvider.onCities = _fail;
    lookupsProvider.onJobTypes = _fail;
    await searchWithFilter();

    final controller = Get.put(SetFilterController());
    await pumpEventQueue();

    expect(controller.citiesFailed, isTrue);
    expect(controller.jobTypesFailed, isTrue);
    expect(controller.selectedCity?.id, 2);
    expect(controller.selectedJobTypes.single.id, 1);

    // Retry: the selection now points at the freshly loaded items.
    profileProvider.onCities = () async => ok(lookups([1, 2]));
    await controller.getCities();
    expect(controller.citiesFailed, isFalse);
    expect(controller.selectedCity, same(controller.cities!.data![1]));
  });

  test('Reset clears city, position level and the rest', () async {
    await searchWithFilter();
    final controller = Get.put(SetFilterController());
    await pumpEventQueue();
    controller.onSelectPositionLevel(controller.positionLevel!.data!.first);
    controller.updateSalaryRange(const RangeValues(5, 20));
    controller.experienceController.text = '3';

    controller.onReset();

    expect(controller.selectedCity, isNull);
    expect(controller.selectedPositionLevel, isNull);
    expect(controller.selectedJobTypes, isEmpty);
    expect(controller.salaryTouched, isFalse);
    expect(controller.experienceController.text, isEmpty);
  });

  testWidgets('Apply waits for lookups; a failed one offers Retry', (
    tester,
  ) async {
    final cities = Completer<ApiResponse<LookupResponseModelList>>();
    profileProvider.onCities = () => cities.future;
    Get.put(JobSearchController());
    Get.put(SetFilterController());
    await pumpApp(tester, const SetFilterView());
    await tester.pump();

    AppButton apply() => tester.widget(find.byType(AppButton));
    expect(apply().isDisabled, isTrue);

    cities.completeError(ApiException('no'));
    await tester.pumpAndSettle();
    expect(apply().isDisabled, isFalse);
    expect(find.byKey(const Key(TestKeys.retryButton)), findsOneWidget);
  });

  testWidgets('Apply closes the screen even with a snackbar open', (
    tester,
  ) async {
    Get.put(JobSearchController());
    await pumpApp(tester, const Scaffold(body: Text('search screen')));
    Get.to(
      () => const SetFilterView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => SetFilterController())),
    );
    await tester.pumpAndSettle();

    Get.snackbar('hello', 'world', duration: const Duration(seconds: 5));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(tr(LocalKeys.kApply)));
    await tester.pumpAndSettle();

    expect(find.byType(SetFilterView), findsNothing);
    expect(find.text('search screen'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
  });
}
