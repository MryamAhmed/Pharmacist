import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/app_colors.dart';

class CustomCheckBoxWidget extends StatelessWidget {
  final bool isSelected;
  const CustomCheckBoxWidget({
    super.key,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20.spMin,
      height: 20.spMin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        color: isSelected ? AppColors.focusBorderColor : Colors.transparent,
        border: Border.all(
          color: isSelected
              ? AppColors.focusBorderColor
              : AppColors.disabledButtonColor,
          width: 1.w,
        ),
      ),
      child: Center(
        child: isSelected
            ? Icon(
                Icons.check_rounded,
                color: AppColors.whiteText,
                size: 16.spMin,
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
