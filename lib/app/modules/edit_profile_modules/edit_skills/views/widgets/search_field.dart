import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/app_values.dart';
import '../../../../../core/values/localization/get_builder_ids.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../controllers/edit_skills_controller.dart';

class AppSearchField extends GetView<EditSkillsController> {
  const AppSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
          decoration: BoxDecoration(
            color: AppColors.whiteText,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: TextField(
            controller: controller.searchController,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: LocalKeys.kSearchSkills.tr,
            ),
          ),
        ),
        const Gap(8),
        GetBuilder<EditSkillsController>(
          id: GetBuilderIDs.skillsSelector,
          builder: (controller) {
            return Column(
              children: [
                ...controller.filteredSkills.map(
                  (skill) => ListTile(
                    title: AppText(
                      text: skill.keyword ?? "",
                      style: AppTextStyles.englishRegular12,
                    ),
                    onTap: () => controller.onSelectSkill(skill),
                  ),
                ),

                if (controller.isSkillNotFound())
                  ListTile(
                    title: AppText(
                      text:
                          '${LocalKeys.kAdd.tr} "${controller.searchController.text}"',
                      style: AppTextStyles.englishRegular12.copyWith(
                        color: AppColors.focusBorderColor,
                      ),
                    ),
                    onTap: () {
                      controller.addSkill(controller.searchController.text);
                    },
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
