import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/job_card_widget.dart';
import 'package:job_finder/app/core/widgets/rating_widget.dart';
import 'package:job_finder/app/data/models/job_details_model.dart';
import 'package:job_finder/app/data/models/job_details_response_model.dart';
import 'package:job_finder/app/data/models/job_filter_state.dart';
import 'package:job_finder/app/data/models/jobs_list_model.dart';
import 'package:job_finder/app/data/models/pharmacy_details_model.dart';
import 'package:job_finder/app/data/models/rating_model.dart';
import 'package:job_finder/app/modules/job_details/views/about_company_widget.dart';
import 'package:job_finder/app/modules/job_details/views/about_job_widget.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/job_header_widget.dart';
import 'package:link_text/link_text.dart';

import '../../helpers/jobs_fakes.dart';

void main() {
  setUp(setUpJobsTest);
  tearDown(resetJobsTest);

  test('the company gallery is parsed under either spelling', () {
    for (final key in ['gallery', 'gallrey']) {
      final pharmacy = PharmacyDetailsModel.fromJson({
        key: ['https://example.com/a.png', null],
      });
      expect(pharmacy.gallrey, ['https://example.com/a.png']);
    }
    expect(PharmacyDetailsModel.fromJson({}).gallrey, isNull);
  });

  test('salary labels and request round the same way, without "K"', () {
    final state = JobFilterState(salary: const RangeValues(10.6, 39.7));
    expect(state.activeFilters(yearsLabel: 'Years').single.label, '11 - 40');
    expect(state.toRequest().minHourRate, 11);
    expect(state.toRequest().maxHourRate, 40);
  });

  testWidgets('time ago: singular units and the year of old dates', (
    tester,
  ) async {
    await pumpApp(tester, const SizedBox());
    String ago(Duration d) => DateFormatter.formatTimeAgo(
      DateTime.now().subtract(d).toIso8601String(),
    );

    expect(ago(const Duration(minutes: 1, seconds: 5)), '1 min ago');
    expect(ago(const Duration(minutes: 2, seconds: 5)), '2 mins ago');
    expect(ago(const Duration(hours: 1, minutes: 5)), '1 hour ago');
    expect(DateFormatter.formatTimeAgo('2020-03-05T10:00:00'), '5 March 2020');
  });

  testWidgets('a rating of 3.2 does not look like 4', (tester) async {
    await pumpApp(
      tester,
      const Scaffold(body: RatingWidget(rating: 3.2, interactive: false)),
    );

    final clip = tester.widget<ClipRect>(
      find.descendant(
        of: find.byType(RatingWidget),
        matching: find.byWidgetPredicate(
          (w) => w is ClipRect && w.clipper != null,
        ),
      ),
    );
    final visible = clip.clipper!.getClip(const Size(100, 10));
    expect(visible.width, closeTo(20, 0.001));
  });

  test('the profile header shows an empty rating until version 2', () {
    final source = File(
      'lib/app/modules/home_modules/profile/views/widgets/'
      'profile_header_widget.dart',
    ).readAsStringSync();
    expect(source, contains('rating: 0,'));
  });

  testWidgets('job card: localized units and a large bookmark target', (
    tester,
  ) async {
    var saves = 0;
    await pumpApp(
      tester,
      Scaffold(
        body: JobCardWidget(
          job: PharmacyJobModel(experience: 3, hourRate: 20),
          onSave: () => saves++,
        ),
      ),
    );

    expect(
      find.text('3${tr(LocalKeys.kYearsExperienceShort)}'),
      findsOneWidget,
    );
    expect(find.text('+20.0${tr(LocalKeys.kPerHourShort)}'), findsOneWidget);

    // Well outside the 20px icon.
    final icon = tester.getRect(find.byIcon(Icons.bookmark_border));
    await tester.tapAt(icon.bottomLeft + const Offset(-15, 15));
    expect(saves, 1);
  });

  testWidgets('company tab: no "null" rows, tappable site, one reviews title', (
    tester,
  ) async {
    await pumpApp(
      tester,
      Scaffold(
        body: SingleChildScrollView(
          child: AboutCompanyWidget(
            pharmacyDetailsModel: PharmacyDetailsModel(
              website: 'www.example.com',
              ratings: [RatingModel(rate: 3), RatingModel(rate: 4)],
            ),
          ),
        ),
      ),
    );

    expect(find.text('null'), findsNothing);
    expect(find.text(tr(LocalKeys.kEmployeeSize)), findsNothing);
    expect(find.text(tr(LocalKeys.kWorkersReviews)), findsOneWidget);
    expect(
      tester.widget<LinkText>(find.byType(LinkText)).text,
      'https://www.example.com',
    );
  });

  testWidgets('job tab shows rate, bonus, workplace and position', (
    tester,
  ) async {
    await pumpApp(
      tester,
      Scaffold(
        body: SingleChildScrollView(
          child: AboutJobWidget(
            jobDetails: JobDetailsModel(
              hourRate: 25,
              bonus: 100,
              workplaceType: 'Remote',
              position: 'Senior',
            ),
          ),
        ),
      ),
    );

    expect(find.text('25/Hr'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
    expect(find.text('Remote'), findsOneWidget);
    expect(find.text('Senior'), findsOneWidget);
  });

  testWidgets('job header: no lone bullet, long names fit', (tester) async {
    await pumpApp(
      tester,
      Scaffold(
        body: JobHeaderWidget(
          job: JobDetailsResponseModel(
            pharmacy: PharmacyDetailsModel(pharmacyName: 'Very long ' * 20),
          ),
        ),
      ),
    );

    expect(find.textContaining('•'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
