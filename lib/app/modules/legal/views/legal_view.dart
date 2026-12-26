import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/values/app_text_style.dart';
import '../../../core/values/app_values.dart';
import '../../../core/values/legal_content.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../core/widgets/app_scaffold.dart';

/// Read only screen for one legal document, in the app's language.
class LegalView extends StatelessWidget {
  const LegalView({
    super.key,
    required this.titleKey,
    required this.englishContent,
    required this.arabicContent,
  });

  const LegalView.terms({Key? key})
    : this(
        key: key,
        titleKey: LocalKeys.kTermsAndConditions,
        englishContent: LegalContent.termsEn,
        arabicContent: LegalContent.termsAr,
      );

  const LegalView.privacyPolicy({Key? key})
    : this(
        key: key,
        titleKey: LocalKeys.kPrivacyPolicy,
        englishContent: LegalContent.privacyPolicyEn,
        arabicContent: LegalContent.privacyPolicyAr,
      );

  final String titleKey;
  final String englishContent;
  final String arabicContent;

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';
    final String content = isArabic ? arabicContent : englishContent;

    return AppScaffold(
      showAppBar: true,
      appBarTitle: titleKey.tr,
      body: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: content.trim().split('\n').map(_buildLine).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildLine(String line) {
    final bodyStyle = AppTextStyles.englishRegular12.copyWith(height: 1.5);

    if (line.isEmpty) return const Gap(AppPadding.p8);
    if (line.startsWith('## ')) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppPadding.p6),
        child: Text(line.substring(3), style: AppTextStyles.englishBold16),
      );
    }
    if (line.startsWith('• ')) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppPadding.p4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('•', style: bodyStyle),
            const Gap(AppPadding.p8),
            Expanded(child: Text(line.substring(2), style: bodyStyle)),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AppPadding.p4),
      child: Text(line, style: bodyStyle),
    );
  }
}
