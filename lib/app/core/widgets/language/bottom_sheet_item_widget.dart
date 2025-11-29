import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../values/app_colors.dart';
import '../../values/app_constants.dart';
import '../../values/app_text_style.dart';
import '../../values/app_values.dart';
import '../custom_radio_widget.dart';

class SelectItemWidget extends StatelessWidget {
  final String? svgIcon;
  final Widget? leadingWidget;
  final Widget? trailingWidget;
  final bool isAssets;
  final String? package;
  final String? name;
  final String? subName;
  final bool isSelected;
  final VoidCallback onTap;
  final EdgeInsetsGeometry? padding;
  final double? iconWidth;
  final double? iconHeight;
  const SelectItemWidget({
    super.key,
    this.svgIcon,
    this.name,
    this.subName,
    required this.isSelected,
    required this.onTap,
    this.isAssets = false,
    this.package,
    this.leadingWidget,
    this.padding,
    this.trailingWidget,
    this.iconWidth,
    this.iconHeight,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blur50Color : Colors.transparent,
          border: Border.all(
            color: isSelected
                ? AppColors.blur200Color
                : AppColors.disabledButtonColor,
            width: 1.5.w,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: padding ??
            const EdgeInsets.symmetric(
              horizontal: AppPadding.p16,
              vertical: AppPadding.p20,
            ),
        child: Row(
          children: [
            if (leadingWidget != null) leadingWidget!,
            if (svgIcon != null)
              isAssets
                  ? Image.asset(
                      svgIcon!,
                      width: iconWidth ?? 22.w,
                      height: iconHeight ?? 16.h,
                      package: package,
                    )
                  : SvgPicture.asset(
                      svgIcon!,
                      width: iconWidth ?? 22.w,
                      height: iconHeight ?? 16.h,
                    ),
            if (svgIcon != null || leadingWidget != null) const Gap(8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name ?? AppConstants.shimmerDefaultText,
                    style: AppTextStyles.montserratArabicRegular14,
                  ),
                  if (subName != null) const Gap(4),
                  if (subName != null)
                    Text(
                      subName ?? AppConstants.shimmerDefaultText,
                      style: AppTextStyles.montserratArabicLight10.copyWith(
                        color: AppColors.subTitleBlackColor,
                      ),
                    ),
                ],
              ),
            ),
            trailingWidget ?? CustomRadioWidget(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}
