import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';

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

  static void pickYearOnly({
    required BuildContext context,
    required DateTime firstDate,
    required DateTime lastDate,
    required DateTime initialDate,
    required ValueChanged<DateTime> onChanged,
  }) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          // Plain Text on purpose: AppText uses AutoSizeText (LayoutBuilder),
          // which AlertDialog's intrinsic-size pass can't measure.
          title: Text(
            LocalKeys.kSelectYear.tr,
            style: AppTextStyles.englishRegular16,
          ),
          content: SizedBox(
            height: 300.h,
            width: 300.w,
            child: YearPicker(
              firstDate: firstDate,
              lastDate: lastDate,
              selectedDate: initialDate,
              onChanged: (DateTime dateTime) {
                onChanged(dateTime);
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
    );
  }
}
