/// The offline dialog must come back on every new outage.
library;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/dialogs/title_message_dialog.dart';
import 'package:job_finder/app/data/services/internet_connectivity_service.dart';

void main() {
  testWidgets('offline dialog shows again after being closed or cleared', (
    tester,
  ) async {
    final service = InternetConnectivityService();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, __) => const GetMaterialApp(home: Scaffold()),
      ),
    );

    service.showNoInternetDialog();
    await tester.pumpAndSettle();
    await tester.tap(find.text(LocalKeys.kTryAgain));
    await tester.pumpAndSettle();
    expect(find.byType(TitleMessageDialog), findsNothing);

    service.showNoInternetDialog();
    await tester.pumpAndSettle();
    expect(find.byType(TitleMessageDialog), findsOneWidget);

    // Removed by a navigation reset rather than by the service.
    Get.offAll(() => const Scaffold());
    await tester.pumpAndSettle();
    service.showNoInternetDialog();
    await tester.pumpAndSettle();
    expect(find.byType(TitleMessageDialog), findsOneWidget);
  });
}
