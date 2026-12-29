/// QA-78 and QA-79: no empty "Requirements" heading, no raw enum names.
library;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/app_translations.dart';
import 'package:job_finder/app/data/models/job_details_model.dart';
import 'package:job_finder/app/modules/job_details/views/about_job_widget.dart';

void main() {
  testWidgets('hides empty requirements and translates the job type', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, __) => GetMaterialApp(
          translations: AppTranslations(),
          locale: const Locale('en'),
          home: Scaffold(
            body: SingleChildScrollView(
              child: AboutJobWidget(
                jobDetails: JobDetailsModel(
                  requirements: '',
                  jobType: 'FullTime',
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Requirements'), findsNothing);
    expect(find.text('Full Time'), findsOneWidget);
  });
}
