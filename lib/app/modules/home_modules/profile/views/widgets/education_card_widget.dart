import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/data/models/education_response_model.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../controllers/profile_controller.dart';
import 'edit_item_widget.dart';

class EducationCardWidget extends GetView<ProfileController> {
  const EducationCardWidget({super.key, required this.educationResponseModel});
  final EducationResponseModel? educationResponseModel;
  @override
  Widget build(BuildContext context) {
    return EditItemWidget(
      title: LocalKeys.kEducation.tr,
      icon: Assets.images.icons.education.path,
      onTapEdit: controller.onTapEditEducation,
      child: (educationResponseModel?.university != null)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text:
                      "${educationResponseModel?.faculty ?? ""} -"
                      " ${educationResponseModel?.specification ?? ""}",
                  style: AppTextStyles.englishBold14,
                ),
                const Gap(8),
                AppText(
                  text: educationResponseModel?.university ?? "",
                  style: AppTextStyles.englishRegular14,
                ),
                AppText(
                  text: "${educationResponseModel?.graduationYear ?? ""}",
                  style: AppTextStyles.englishRegular14,
                ),
              ],
            )
          : null,
    );
  }
}
