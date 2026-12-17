import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

class JobTypeSelector<T> extends StatelessWidget {
  final List<T> selectedTypes;
  final List<T> items;
  final ValueChanged<List<T>> onChanged;
  final String Function(T item) labelBuilder;

  const JobTypeSelector({
    super.key,
    required this.selectedTypes,
    required this.onChanged,
    required this.items,
    required this.labelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        final isChecked = selectedTypes.contains(item);
        return Container(
          padding: const EdgeInsetsDirectional.fromSTEB(0, 2, 8, 2),
          decoration: BoxDecoration(
            color: AppColors.whiteText,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.scale(
                scale: 0.9,
                child: Checkbox(
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: isChecked,
                  onChanged: (value) {
                    final newSelected = List<T>.from(selectedTypes);

                    if (value == true) {
                      if (!newSelected.contains(item)) {
                        newSelected.add(item);
                      }
                    } else {
                      newSelected.remove(item);
                    }
                    onChanged(newSelected);
                  },
                ),
              ),
              AppText(
                text: labelBuilder(item),
                style: AppTextStyles.englishRegular12,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
