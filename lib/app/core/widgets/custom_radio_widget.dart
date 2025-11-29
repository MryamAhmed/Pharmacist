import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/app_colors.dart';
import '../values/app_values.dart';

class CustomRadioWidget extends StatelessWidget {
  final bool isSelected;
  const CustomRadioWidget({
    super.key,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16.w,
      height: 16.w,
      padding: const EdgeInsets.all(AppPadding.p4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected
              ? AppColors.focusBorderColor
              : AppColors.disabledButtonColor,
          width: 1.w,
        ),
      ),
      child: CircleAvatar(
        radius: 8.r,
        backgroundColor:
            isSelected ? AppColors.focusBorderColor : Colors.transparent,
      ),
    );
  }
}
