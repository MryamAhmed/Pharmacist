import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../values/app_colors.dart';
import '../values/app_values.dart';

class DotsIndicatorsWidget extends StatelessWidget {
  final int length;
  final int currentIndex;
  const DotsIndicatorsWidget({
    super.key,
    required this.length,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        length,
        (index) => Container(
          width: 6.h,
          height: 6.h,
          margin: const EdgeInsetsDirectional.fromSTEB(
            0,
            0,
            AppMargin.m4,
            0,
          ),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index == currentIndex
                ? AppColors.primaryColor
                : AppColors.disableProgressIndicatorColor,
          ),
        ),
      ),
    );
  }
}
