import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import 'app_text.dart';
import 'custom_radio_widget.dart';

class CustomItemWidget extends StatelessWidget {
  final bool isSelected;
  final String text;
  final Widget? gapBetweenTextAndRadio;
  final bool showRadio;
  final EdgeInsetsGeometry? padding;
  final TextStyle? selectedTextStyle;
  final TextStyle? unselectedTextStyle;
  const CustomItemWidget({
    super.key,
    required this.isSelected,
    required this.text,
    this.gapBetweenTextAndRadio,
    this.showRadio = true,
    this.padding,
    this.selectedTextStyle,
    this.unselectedTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ??
          const EdgeInsetsDirectional.fromSTEB(
            AppPadding.p16,
            AppPadding.p8,
            AppPadding.p8,
            AppPadding.p8,
          ),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected
              ? AppColors.blur200Color
              : AppColors.disabledButtonColor,
          width: 1.5.w,
        ),
        borderRadius: BorderRadius.circular(100.r),
        color: isSelected ? AppColors.blur50Color : Colors.transparent,
      ),
      child: Row(
        children: [
          AppText(
            key: Key(text),
            text: text,
            style: isSelected
                ? selectedTextStyle ?? AppTextStyles.montserratArabicRegular14
                : unselectedTextStyle ??
                    AppTextStyles.montserratArabicRegular14,
          ),
          if (showRadio) gapBetweenTextAndRadio ?? const Gap(6),
          if (showRadio) CustomRadioWidget(isSelected: isSelected),
        ],
      ),
    );
  }
}
