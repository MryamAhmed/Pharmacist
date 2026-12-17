import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../values/localization/local_keys.dart';
import 'app_text.dart';

class AppCustomDropDown<T> extends StatelessWidget {
  final T? value;
  final List<T> items;
  final String? hint;
  final Function(T?) onChanged;

  /// Converts item to display text
  final String Function(T item) itemLabel;

  const AppCustomDropDown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.itemLabel,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.whiteText,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          dropdownColor: AppColors.whiteText,
          isExpanded: true,

          icon: Assets.images.icons.arrowDownIcon.svg(
            height: 16.spMin,
            width: 16.spMin,
            colorFilter: const ColorFilter.mode(
              AppColors.blackText,
              BlendMode.srcIn,
            ),
          ),

          hint: AppText(
            text: hint ?? LocalKeys.kSelectHere.tr,
            style: AppTextStyles.englishRegular12LabelBlackColor,
          ),

          items: items.map((item) {
            return DropdownMenuItem<T>(
              value: item,
              child: AppText(
                text: itemLabel(item),
                style: AppTextStyles.englishRegular12,
              ),
            );
          }).toList(),

          onChanged: onChanged,
        ),
      ),
    );
  }
}
