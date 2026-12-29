import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';
import 'package:job_finder/app/data/models/job_details_model.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/title_description_widget.dart';

import '../controllers/job_details_controller.dart';

class AboutJobWidget extends GetView<JobDetailsController> {
  const AboutJobWidget({super.key, required this.jobDetails});
  final JobDetailsModel? jobDetails;
  @override
  Widget build(BuildContext context) {
    return jobDetails == null
        ? const SizedBox()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleDescriptionWidget(
                title: LocalKeys.kJobDescription.tr,
                description: jobDetails!.description,
              ),
              ..._optional(
                LocalKeys.kRequirements.tr,
                jobDetails!.requirements,
              ),
              const Gap(16),
              AppText(
                text: LocalKeys.kInformations.tr,
                style: AppTextStyles.englishBold14,
              ),
              const Gap(12),
              TitleDescriptionWidget(
                title: LocalKeys.kQualification.tr,
                description: jobDetails!.qualification,
              ),
              const Gap(16),
              if (jobDetails!.experience != null) ...[
                TitleDescriptionWidget(
                  title: LocalKeys.kExperience.tr,
                  description:
                      "${jobDetails!.experience!} ${LocalKeys.kYears.tr}",
                ),
                const Gap(16),
              ],
              TitleDescriptionWidget(
                title: LocalKeys.kJobType.tr,
                description: _jobType(jobDetails!.jobType),
              ),
              ..._optional(
                LocalKeys.kJobWorkplace.tr,
                jobDetails!.workplaceType,
              ),
              ..._optional(LocalKeys.kPositionLevel.tr, jobDetails!.position),
              ..._optional(
                LocalKeys.kHourlyRate.tr,
                jobDetails!.hourRate == null
                    ? null
                    : '${_number(jobDetails!.hourRate!)}'
                          '${LocalKeys.kPerHourShort.tr}',
              ),
              ..._optional(
                LocalKeys.kBonus.tr,
                (jobDetails!.bonus ?? 0) > 0
                    ? _number(jobDetails!.bonus!)
                    : null,
              ),
              if (jobDetails!.facilities != null &&
                  jobDetails!.facilities!.isNotEmpty) ...[
                const Gap(16),
                TitleDescriptionWidget(
                  title: LocalKeys.kFacilitiesAndOthers.tr,
                  description: jobDetails!.facilities,
                ),
              ],
            ],
          );
  }

  /// The server sends enum names such as "FullTime".
  String? _jobType(String? value) => switch (value) {
    'FullTime' => LocalKeys.kFullTime.tr,
    'PartTime' => LocalKeys.kPartTime.tr,
    _ => value,
  };

  /// A titled row, left out when there is nothing to show.
  List<Widget> _optional(String title, String? value) => [
    if (value != null && value.trim().isNotEmpty) ...[
      const Gap(16),
      TitleDescriptionWidget(title: title, description: value),
    ],
  ];

  /// 20.0 -> "20", 20.5 -> "20.5".
  String _number(double value) =>
      value == value.roundToDouble() ? '${value.round()}' : '$value';
}
