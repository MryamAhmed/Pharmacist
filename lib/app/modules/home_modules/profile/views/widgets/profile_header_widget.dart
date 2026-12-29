import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/modules/home_modules/profile/controllers/profile_controller.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/app_values.dart';
import '../../../../../core/values/localization/get_builder_ids.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../../../../core/widgets/rating_widget.dart';

class ProfileHeaderWidget extends GetView<ProfileController> {
  const ProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 107.h,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.images.backgrounds.profileHeaderBg.path),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p24.w,
          vertical: AppPadding.p24.h,
        ),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GetBuilder<ProfileController>(
              id: GetBuilderIDs.profilePhoto,
              builder: (controller) {
                return GestureDetector(
                  onTap: controller.onTapProfilePhoto,
                  child: controller.profilePhoto != null
                      ? CircleAvatar(
                          radius: 30.spMin,
                          backgroundImage: FileImage(controller.profilePhoto!),
                        )
                      // No photo yet: neutral circle with the person icon.
                      : CircleAvatar(
                          radius: 30.spMin,
                          backgroundColor: AppColors.whiteText,
                          child: Assets.images.icons.user.svg(
                            height: 34.spMin,
                            width: 34.spMin,
                            colorFilter: const ColorFilter.mode(
                              AppColors.primaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                );
              },
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(
                    text: controller.authService.userName ?? "",
                    style: AppTextStyles.englishMedium16White,
                  ),
                  const Gap(4),
                  // Version 1 has no ratings yet, so every star is empty.
                  // Version 2 will pass the rating from the API.
                  RatingWidget(
                    interactive: false,
                    rating: 0,
                    // The default unfilled star is solid pale yellow, which
                    // reads as a full rating on this dark header.
                    unfilledWidget: Icon(
                      Icons.star_outline_rounded,
                      color: AppColors.whiteText,
                      size: 18.spMin,
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: controller.onTapShare,
              child: Assets.images.icons.share.svg(
                height: 24.spMin,
                width: 24.spMin,
              ),
            ),
            const Gap(12),
            InkWell(
              onTap: controller.navigateToSettings,
              child: Assets.images.icons.settings.svg(
                height: 24.spMin,
                width: 24.spMin,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
