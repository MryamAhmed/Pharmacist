import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../values/localization/local_keys.dart';
import 'App_button.dart';

class RequestBottomNavBar extends StatelessWidget {
  const RequestBottomNavBar({
    super.key,
    required this.onTapSubmit,
    required this.onTapCancel,
    required this.submitKey,
    required this.cancelKey,
    this.isSubmitLoading = false,
    this.submitText,
    this.cancelText,
    this.isSubmitDisabled = false,
    this.needPadding = true,
    this.needShadow = true,
  });

  final VoidCallback onTapSubmit;
  final VoidCallback onTapCancel;
  final Key submitKey;
  final Key cancelKey;
  final bool isSubmitLoading;
  final String? submitText;
  final String? cancelText;
  final bool isSubmitDisabled;
  final bool needPadding;
  final bool needShadow;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: needPadding
          ? const EdgeInsets.all(AppPadding.p16)
          : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: AppColors.whiteText,
        boxShadow: needShadow
            ? [
                BoxShadow(
                  color: AppColors.shadowColor.withValues(alpha: 0.16),
                  blurRadius: 24,
                  spreadRadius: -8,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: AppColors.blackText.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: AppButton(
              key: submitKey,
              text: submitText ?? LocalKeys.kSendRequest.tr,
              onPressed: onTapSubmit,
              isDisabled: isSubmitDisabled || isSubmitLoading,
              isLoading: isSubmitLoading,
              backgroundColor: AppColors.primaryColor,
              textStyle: AppTextStyles.englishLight16.copyWith(
                color: AppColors.whiteText,
              ),
            ),
          ),
          const Gap(8),
          Expanded(
            flex: 1,
            child: AppButton(
              key: cancelKey,
              text: cancelText ?? LocalKeys.kCancel.tr,
              onPressed: onTapCancel,
              hasBorder: true,
              backgroundColor: Colors.transparent,
              textStyle: AppTextStyles.englishLight14.copyWith(
                color: AppColors.skipButtonColor,
              ),
              borderColor: AppColors.disabledButtonColor,
            ),
          ),
        ],
      ),
    );
  }
}
