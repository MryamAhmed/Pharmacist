import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../../../../data/models/experience_response_model.dart';
import '../../controllers/profile_controller.dart';
import 'edit_item_widget.dart';

class ExperienceCardWidget extends GetView<ProfileController> {
  const ExperienceCardWidget({
    super.key,
    required this.experienceResponseModel,
  });
  final List<ExperienceResponseModel>? experienceResponseModel;

  String _period(ExperienceResponseModel job) {
    final start = DateFormatter.formatDateToMMMYYYY(stringDate: job.startDate);
    if (start.isEmpty) return "";
    final end = (job.isCurrent ?? false)
        ? LocalKeys.kPresent.tr
        : DateFormatter.formatDateToMMMYYYY(stringDate: job.endDate);
    return end.isEmpty ? start : "$start - $end";
  }

  @override
  Widget build(BuildContext context) {
    return EditItemWidget(
      title: LocalKeys.kWorkExperience.tr,
      icon: Assets.images.icons.work.path,
      onTapEdit: controller.onTapEditExperience,
      child: (experienceResponseModel?.isNotEmpty ?? false)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (index, job)
                    in experienceResponseModel!.indexed) ...[
                  if (index > 0) const Gap(12),
                  AppText(
                    text: job.jobTitle ?? "",
                    style: AppTextStyles.englishBold14,
                  ),
                  const Gap(8),
                  AppText(
                    text: job.pharmacyName ?? "",
                    style: AppTextStyles.englishRegular14,
                  ),
                  if (_period(job).isNotEmpty)
                    AppText(
                      text: _period(job),
                      style: AppTextStyles.englishRegular14,
                    ),
                ],
              ],
            )
          : null,
    );
  }
}
