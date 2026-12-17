import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_values.dart';

class ChipWidget extends StatelessWidget {
  const ChipWidget({super.key, required this.child, this.backgroundColor});
  final Widget child;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p8),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: child,
    );
  }
}
