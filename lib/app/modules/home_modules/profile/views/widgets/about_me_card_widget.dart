import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../../../../data/models/doctor_response_model.dart';
import '../../controllers/profile_controller.dart';
import 'edit_item_widget.dart';

class AboutMeCardWidget extends GetView<ProfileController> {
  const AboutMeCardWidget({super.key, required this.doctorProfileModel});
  final DoctorResponseModel? doctorProfileModel;
  @override
  Widget build(BuildContext context) {
    return EditItemWidget(
      title: LocalKeys.kAboutMe.tr,
      icon: Assets.images.icons.profile.path,
      onTapEdit: controller.onTapEditAboutMe,
      child: (doctorProfileModel?.city != null)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text:
                      "${doctorProfileModel?.nationality ?? ""},"
                      " ${doctorProfileModel?.city ?? ""},"
                      " ${doctorProfileModel?.preferredWorkArea ?? ""}",
                  style: AppTextStyles.englishBold14,
                ),
                const Gap(8),
                AppText(
                  text: doctorProfileModel?.phoneNumber ?? "",
                  style: AppTextStyles.englishRegular14,
                ),
              ],
            )
          : null,
    );
  }
}
