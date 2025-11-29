import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../values/app_text_style.dart';
import '../../values/app_values.dart';
import '../../values/localization/local_keys.dart';
import '../app_button.dart';
import '../app_text.dart';

class TitleMessageDialog extends StatelessWidget {
  final String? title;
  final TextStyle? titleStyle;
  final String? message;
  final TextStyle? messageStyle;
  final double? gapBetweenTitleAndMessage;
  final double? gapBetweenImageAndTitle;
  final double? gapBetweenMessageAndButton;
  final double? gapBetweenButtons;
  final String? buttonText;
  final VoidCallback? onButtonClick;
  final double? buttonHeight;
  final double? buttonWidth;
  final TextStyle? buttonTextStyle;
  final double? buttonBorderRadius;
  final Color? buttonBackgroundColor;
  final Color? buttonBorderColor;
  final Color? textColor;
  final bool needIcon;
  final String? cancelButtonText;
  final VoidCallback? onCancelButtonClick;
  final double? cancelButtonHeight;
  final double? cancelButtonWidth;
  final TextStyle? cancelButtonTextStyle;
  final double? cancelButtonBorderRadius;
  final Color? cancelButtonBackgroundColor;
  final Color? cancelButtonBorderColor;
  final bool needTwoButtons;
  final Widget? icon;
  final bool isLoading;
  const TitleMessageDialog({
    Key? key,
    this.title,
    this.titleStyle,
    this.message,
    this.messageStyle,
    this.buttonText,
    this.onButtonClick,
    this.gapBetweenTitleAndMessage,
    this.gapBetweenImageAndTitle,
    this.gapBetweenMessageAndButton,
    this.gapBetweenButtons,
    this.buttonHeight,
    this.buttonWidth,
    this.buttonTextStyle,
    this.buttonBorderRadius,
    this.textColor,
    this.needIcon = true,
    this.buttonBackgroundColor,
    this.buttonBorderColor,
    this.cancelButtonText,
    this.onCancelButtonClick,
    this.cancelButtonHeight,
    this.cancelButtonWidth,
    this.cancelButtonTextStyle,
    this.cancelButtonBorderRadius,
    this.cancelButtonBackgroundColor,
    this.cancelButtonBorderColor,
    this.needTwoButtons = false,
    this.icon,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
        padding: const EdgeInsets.symmetric(vertical: AppPadding.p16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (needIcon) icon ?? Assets.images.icons.wrongDropIcon.svg(),
            Gap(gapBetweenImageAndTitle ?? 8),
            if (title != null)
              AppText(
                text: title!,
                key: Key(title!),
                style: titleStyle ?? AppTextStyles.montserratArabicRegular14,
              ),
            Gap(gapBetweenTitleAndMessage ?? 8),
            if (message != null)
              SizedBox(
                width: Get.width * 0.7,
                child: Center(
                  child: AppText(
                    text: message!,
                    key: Key(message!),
                    style:
                        messageStyle ?? AppTextStyles.montserratArabicRegular14,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            Gap(gapBetweenMessageAndButton ?? 8),
            needTwoButtons
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p16,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            isLoading: isLoading,
                            isDisabled: isLoading,
                            hasBorder: true,
                            backgroundColor: buttonBackgroundColor,
                            borderColor: buttonBorderColor,
                            key: Key(buttonText ?? LocalKeys.kOk.tr),
                            onPressed: onButtonClick ?? Get.back,
                            text: buttonText ?? LocalKeys.kOk.tr,
                            width: buttonWidth,
                            height: buttonHeight ?? 50.h,
                            textColor: textColor,
                            textStyle:
                                buttonTextStyle ??
                                AppTextStyles.montserratArabicLight16,
                            borderRadius: buttonBorderRadius ?? 8.r,
                          ),
                        ),
                        Gap(gapBetweenButtons ?? 8),
                        Expanded(
                          child: AppButton(
                            hasBorder: true,
                            backgroundColor: cancelButtonBackgroundColor,
                            borderColor: cancelButtonBorderColor,
                            key: Key(cancelButtonText ?? LocalKeys.kCancel.tr),
                            onPressed: onCancelButtonClick ?? Get.back,
                            text: cancelButtonText ?? LocalKeys.kCancel.tr,
                            width: cancelButtonWidth,
                            height: cancelButtonHeight ?? 50.h,
                            textColor: textColor,
                            textStyle:
                                cancelButtonTextStyle ??
                                AppTextStyles.montserratArabicLight16,
                            borderRadius: cancelButtonBorderRadius ?? 8.r,
                          ),
                        ),
                      ],
                    ),
                  )
                : AppButton(
                    isLoading: isLoading,
                    isDisabled: isLoading,
                    hasBorder: true,
                    backgroundColor: buttonBackgroundColor,
                    borderColor: buttonBorderColor,
                    key: Key(buttonText ?? LocalKeys.kOk.tr),
                    onPressed: onButtonClick ?? Get.back,
                    text: buttonText ?? LocalKeys.kOk.tr,
                    width: buttonWidth ?? 130.w,
                    height: buttonHeight ?? 50.h,
                    textColor: textColor,
                    textStyle:
                        buttonTextStyle ??
                        AppTextStyles.montserratArabicLight16,
                    borderRadius: buttonBorderRadius ?? 8.r,
                  ),
          ],
        ),
      ),
    );
  }
}
