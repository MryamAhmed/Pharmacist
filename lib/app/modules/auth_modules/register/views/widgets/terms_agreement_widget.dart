import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/localization/local_keys.dart';

/// "I agree to the Terms and Privacy Policy" row with its required error.
class TermsAgreementWidget extends StatelessWidget {
  const TermsAgreementWidget({
    super.key,
    required this.value,
    required this.showError,
    required this.onChanged,
    required this.onTapTerms,
    required this.onTapPrivacy,
  });

  final bool value;
  final bool showError;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onTapTerms;
  final VoidCallback onTapPrivacy;

  @override
  Widget build(BuildContext context) {
    final Color borderColor = showError
        ? AppColors.redTextColor
        : AppColors.primaryColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(
              height: 20.spMin,
              width: 20.spMin,
              child: Checkbox(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                value: value,
                checkColor: AppColors.primaryColor,
                fillColor: WidgetStateProperty.all(Colors.white),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                side: WidgetStateBorderSide.resolveWith(
                  (states) => BorderSide(color: borderColor, width: 1),
                ),
                onChanged: onChanged,
              ),
            ),
            const Gap(8),
            Expanded(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 4,
                children: [
                  Text(
                    LocalKeys.kIAgreeTo.tr,
                    style: AppTextStyles.englishRegular12,
                  ),
                  _link(LocalKeys.kTermsOfUse.tr, onTapTerms),
                  Text(
                    LocalKeys.kAnd.tr,
                    style: AppTextStyles.englishRegular12,
                  ),
                  _link(LocalKeys.kPrivacyPolicy.tr, onTapPrivacy),
                ],
              ),
            ),
          ],
        ),
        if (showError) ...[
          const Gap(6),
          Text(
            LocalKeys.kMustAcceptTerms.tr,
            style: AppTextStyles.englishRegular12Red,
          ),
        ],
      ],
    );
  }

  Widget _link(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: AppTextStyles.englishRegular12PrimaryColorUnderline,
      ),
    );
  }
}
