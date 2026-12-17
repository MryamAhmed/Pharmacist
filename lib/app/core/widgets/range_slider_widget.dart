import 'package:flutter/material.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

class AppRangeSlider extends StatelessWidget {
  final RangeValues values;
  final double min;
  final double max;
  final int? divisions;
  final ValueChanged<RangeValues> onChanged;
  final String Function(double value)? labelBuilder;

  const AppRangeSlider({
    super.key,
    required this.values,
    required this.onChanged,
    this.min = 0,
    this.max = 10000,
    this.divisions,
    this.labelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RangeSlider(
          min: min,
          max: max,
          divisions: divisions,
          values: values,
          labels: RangeLabels(
            values.start.round().toString(),
            values.end.round().toString(),
          ),
          onChanged: onChanged,
        ),

        /// Values text
        AppText(
          text: labelBuilder != null
              ? "${labelBuilder!(values.start)} - ${labelBuilder!(values.end)}"
              : "${values.start.round()} - ${values.end.round()}",
          style: AppTextStyles.englishBold14,
        ),
      ],
    );
  }
}
