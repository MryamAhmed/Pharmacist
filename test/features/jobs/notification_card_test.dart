/// QA-34: there is no delete API, so a notification offers no Delete button.
library;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/data/models/notification.dart';
import 'package:job_finder/app/modules/notifications/views/widgets/notification_card.dart';

void main() {
  testWidgets('a notification has no Delete button', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, __) => GetMaterialApp(
          home: Scaffold(
            body: NotificationCard(
              notification: NotificationModel(
                id: '1',
                title: 'Application sent',
                body: 'Sent for review.',
                isRead: false,
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Application sent'), findsOneWidget);
    expect(find.text(LocalKeys.kDelete), findsNothing);
  });
}
