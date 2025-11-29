import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../values/app_values.dart';

class CustomTimePicker extends StatelessWidget {
  const CustomTimePicker({
    super.key,
    required this.initialDateTime,
    required this.onConfirm,
    this.onCancel,
  });

  final DateTime initialDateTime;
  final ValueChanged<TimeOfDay> onConfirm;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<DateTime> selected =
        ValueNotifier<DateTime>(initialDateTime);

    return SafeArea(
      child: SizedBox(
        height: 320.h,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      onCancel?.call();
                      Get.back();
                    },
                    child: Text(
                      MaterialLocalizations.of(context).cancelButtonLabel,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      final DateTime sel = selected.value;
                      onConfirm(TimeOfDay(hour: sel.hour, minute: sel.minute));
                      Get.back();
                    },
                    child: Text(
                      MaterialLocalizations.of(context).okButtonLabel,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.time,
                use24hFormat: false,
                initialDateTime: initialDateTime,
                onDateTimeChanged: (DateTime dt) {
                  selected.value = dt;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
