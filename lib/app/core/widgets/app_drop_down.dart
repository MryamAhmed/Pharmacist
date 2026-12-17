import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../gen/assets.gen.dart';
import '../values/app_values.dart';

class AppDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final String? hint;
  final Function(String?) onChanged;

  const AppDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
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
        child: DropdownButton<String>(
          value: value,
          dropdownColor: AppColors.whiteText,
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
          isExpanded: true,
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: AppText(
                    text: item,
                    style: AppTextStyles.englishRegular12,
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
