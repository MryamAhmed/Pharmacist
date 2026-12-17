import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../enums/gender.dart';
import '../values/localization/local_keys.dart';

class GenderSelector extends StatelessWidget {
  final Gender? selectedGender;
  final ValueChanged<Gender?> onChanged;

  const GenderSelector({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.whiteText,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Radio<Gender>(
                  value: Gender.Male,
                  groupValue: selectedGender,
                  onChanged: onChanged,
                ),
                AppText(
                  text: LocalKeys.kMale.tr,
                  style: AppTextStyles.englishRegular12,
                ),
              ],
            ),
          ),
        ),
        const Gap(8),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.whiteText,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Radio<Gender>(
                  value: Gender.Female,
                  groupValue: selectedGender,
                  onChanged: onChanged,
                ),
                AppText(
                  text: LocalKeys.kFemale.tr,
                  style: AppTextStyles.englishRegular12,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
