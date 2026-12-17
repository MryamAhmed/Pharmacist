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
              const Gap(16),
              TitleDescriptionWidget(
                title: LocalKeys.kRequirements.tr,
                description: jobDetails!.requirements,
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
                description: jobDetails!.jobType,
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
}
