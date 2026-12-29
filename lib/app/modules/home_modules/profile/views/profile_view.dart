import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/app_loading_widget.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/widgets/about_me_card_widget.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/widgets/certificates_card_widget.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/widgets/education_card_widget.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/widgets/experience_card_widget.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/widgets/profile_header_widget.dart';
import 'package:job_finder/app/modules/home_modules/profile/views/widgets/skills_card_widget.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppPadding.p16),
      child: GetBuilder<ProfileController>(
        id: GetBuilderIDs.profileView,
        builder: (controller) {
          return controller.isLoading
              ? const Center(child: AppLoadingWidget())
              : Column(
                  children: [
                    const ProfileHeaderWidget(),
                    Expanded(
                      // A failed load must not look like an empty profile.
                      child: controller.doctorProfileModel == null
                          ? AppErrorWidget(onRetry: controller.getProfileData)
                          : RefreshIndicator(
                        onRefresh: controller.getProfileData,
                        color: AppColors.primaryColor,
                        child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppPadding.p24,
                          vertical: AppPadding.p16,
                        ),
                        child: Column(
                          children: [
                            AboutMeCardWidget(
                              doctorProfileModel:
                                  controller.doctorProfileModel?.doctor,
                            ),
                            const Gap(12),
                            EducationCardWidget(
                              educationResponseModel:
                                  controller.doctorProfileModel?.education,
                            ),
                            const Gap(12),
                            ExperienceCardWidget(
                              experienceResponseModel:
                                  controller.doctorProfileModel?.workExperience,
                            ),
                            const Gap(12),
                            SkillsCardWidget(
                              skills: controller.doctorProfileModel?.skills,
                            ),
                            const Gap(12),
                            CertificatesCardWidget(
                              certificateList:
                                  controller.doctorProfileModel?.certificates,
                            ),
                          ],
                        ),
                      ),
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}
