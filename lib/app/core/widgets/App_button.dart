import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';

class AppButton extends StatelessWidget {
  final double? height;
  final double? width;
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final bool isDisabled;
  final bool hasBorder;
  final Color? borderColor;
  final double? borderWidth;
  final Color? disabledColor;
  final Widget? leadingWidget;
  final Widget? trailingWidget;
  final Color? textColor;
  final double? borderRadius;
  final bool isLoading;
  final TextStyle? textStyle;
  final Widget? gapBetweenTextAndLeading;
  final EdgeInsetsGeometry? padding;
  final bool fitContent;
  final double elevation;
  const AppButton({
    Key? key,
    this.height,
    this.width,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.disabledColor,
    this.isDisabled = false,
    this.hasBorder = false,
    this.textColor,
    this.borderColor,
    this.leadingWidget,
    this.trailingWidget,
    this.borderRadius,
    this.borderWidth,
    this.isLoading = false,
    this.textStyle,
    this.gapBetweenTextAndLeading,
    this.padding,
    this.fitContent = false,
    this.elevation = 2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fitContent ? null : (width ?? double.infinity),
      height: height ?? 50.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: padding ?? const EdgeInsets.all(AppPadding.p4),
          disabledBackgroundColor:
              disabledColor ?? AppColors.disabledButtonColor,
          backgroundColor: backgroundColor ?? AppColors.primaryColor,
          elevation: hasBorder ? 0 : elevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
            side: hasBorder
                ? BorderSide(
                    color: borderColor ?? AppColors.primaryColor,
                    width: borderWidth ?? 1,
                  )
                : BorderSide.none,
          ),
          minimumSize: Size(
            fitContent ? 0 : (width ?? double.infinity),
            height ?? 50.h,
          ),
        ),
        onPressed: isDisabled ? null : onPressed,
        child: isLoading
            ? SizedBox(
                width: 25.w,
                height: 25.h,
                child: const CircularProgressIndicator(
                  color: AppColors.whiteText,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  leadingWidget ?? const SizedBox(),
                  leadingWidget != null
                      ? gapBetweenTextAndLeading ?? const Gap(8)
                      : const SizedBox(),
                  AutoSizeText(
                    text,
                    style:
                        textStyle ??
                        AppTextStyles.englishBold14.copyWith(
                          color: textColor ?? AppColors.whiteText,
                        ),
                    textDirection: TextDirection.rtl,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  trailingWidget != null ? const Gap(8) : const SizedBox(),
                  trailingWidget ?? const SizedBox(),
                ],
              ),
      ),
    );
  }
}
