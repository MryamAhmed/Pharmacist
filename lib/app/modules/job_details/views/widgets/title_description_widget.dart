import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

class TitleDescriptionWidget extends StatelessWidget {
  const TitleDescriptionWidget({
    super.key,
    required this.title,
    this.description,
    this.descriptionWidget,
  });
  final String title;
  final String? description;
  final Widget? descriptionWidget;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(text: title, style: AppTextStyles.englishBold12),
        const Gap(8),
        if (description != null)
          AppText(
            text: description!,
            style: AppTextStyles.englishRegular12,
            noMaxLinesLimit: true,
          ),
        if (descriptionWidget != null) descriptionWidget!,
      ],
    );
  }
}
