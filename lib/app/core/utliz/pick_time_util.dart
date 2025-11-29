import 'package:flutter/material.dart';

import '../widgets/dialogs/custom_time_picker.dart';

class TimePickerUtil {
  /// A simple, custom 12-hour only time picker (Cupertino style) that
  /// always shows AM/PM and 1-12 hours regardless of locale/platform.
  static Future<TimeOfDay?> pickTime12h({
    required BuildContext context,
    TimeOfDay? initialTime,
  }) async {
    final now = DateTime.now();
    final TimeOfDay initTod = initialTime ?? TimeOfDay.now();
    final DateTime initial = DateTime(
      now.year,
      now.month,
      now.day,
      initTod.hour,
      initTod.minute,
    );

    TimeOfDay? result;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      backgroundColor: Theme.of(context).dialogTheme.backgroundColor,
      builder: (BuildContext ctx) {
        return CustomTimePicker(
          initialDateTime: initial,
          onConfirm: (TimeOfDay t) {
            result = t;
          },
        );
      },
    );

    return result;
  }
}
