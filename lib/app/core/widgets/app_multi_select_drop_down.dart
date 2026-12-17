import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../values/localization/local_keys.dart';
import 'app_text.dart';

class AppMultiSelectDropDown<T> extends StatelessWidget {
  final List<T> selectedValues;
  final String? hint;
  final String Function(T item) itemLabel;
  final VoidCallback onTap;

  const AppMultiSelectDropDown({
    super.key,
    required this.selectedValues,
    required this.itemLabel,
    required this.onTap,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50.h,
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.whiteText,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: AppText(
                text: selectedValues.isEmpty
                    ? (hint ?? LocalKeys.kSelectHere.tr)
                    : selectedValues.map(itemLabel).join(", "),
                style: selectedValues.isEmpty
                    ? AppTextStyles.englishRegular12LabelBlackColor
                    : AppTextStyles.englishRegular12,
              ),
            ),
            Assets.images.icons.arrowDownIcon.svg(
              height: 16.spMin,
              width: 16.spMin,
              colorFilter: const ColorFilter.mode(
                AppColors.blackText,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
