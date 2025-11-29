import 'package:flutter/material.dart';

import '../values/app_colors.dart';

class PickDateUtil {
  // Test hook: when set, pickDate will consume dates from this queue instead of opening the UI.
  // This should only be used by tests.
  static List<DateTime>? testResultsQueue;

  static void pickDate({
    required Function(DateTime) resultCallBack,
    required BuildContext context,
    DateTime? lastDate,
    DateTime? firstDate,
    DateTime? initialDate,
  }) async {
    DateTime? picked;

    if (testResultsQueue != null && testResultsQueue!.isNotEmpty) {
      picked = testResultsQueue!.removeAt(0);
    } else {
      picked = await showDatePicker(
        context: context,
        initialDate: initialDate ?? DateTime.now(),
        firstDate: firstDate ?? DateTime(1900),
        lastDate:
            lastDate ?? DateTime.now().add(const Duration(days: 365 * 100)),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.blackText,
                primary: AppColors.blackText,
              ),
            ),
            child: child!,
          );
        },
      );
    }

    if (picked != null) {
      resultCallBack.call(picked);
    }
  }
}
