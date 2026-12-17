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
                AppText(
                  text: experienceResponseModel?.first.jobTitle ?? "",
                  style: AppTextStyles.englishBold14,
                ),
                const Gap(8),
                AppText(
                  text: experienceResponseModel?.first.pharmacyName ?? "",
                  style: AppTextStyles.englishRegular14,
                ),
                if (experienceResponseModel?.first.startDate != null &&
                    experienceResponseModel?.first.endDate != null)
                  AppText(
                    text:
                        "${DateFormatter.formatDateToMMMYYYY(stringDate: experienceResponseModel?.first.startDate!)} - "
                        "${DateFormatter.formatDateToMMMYYYY(stringDate: experienceResponseModel?.first.endDate!)}",
                    style: AppTextStyles.englishRegular14,
                  )
                else if (experienceResponseModel?.first.startDate != null)
                  AppText(
                    text:
                        "${DateFormatter.formatDateToMMMYYYY(stringDate: experienceResponseModel?.first.startDate!)} ",
                    style: AppTextStyles.englishRegular14,
                  ),
              ],
            )
          : null,
    );
  }
}
