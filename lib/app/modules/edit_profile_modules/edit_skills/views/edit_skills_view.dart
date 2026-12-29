import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/modules/edit_profile_modules/edit_skills/views/widgets/search_field.dart';

import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../shared/profile_editor.dart';
import '../../../../core/widgets/app_loading_widget.dart';
import '../controllers/edit_skills_controller.dart';

class EditSkillsView extends GetView<EditSkillsController> {
  const EditSkillsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return LeaveGuard(
      onLeave: controller.requestLeave,
      child: AppScaffold(
      onBack: controller.requestLeave,
      showAppBar: true,
      appBarTitle: LocalKeys.kSkills.tr,
      bottomNavigationBar: GetBuilder<EditSkillsController>(
        id: GetBuilderIDs.skillsSaveButton,
        builder: (controller) {
          return AppButton(
            text: LocalKeys.kSave.tr,
            onPressed: controller.onTapSave,
            isLoading: controller.isSaving,
            isDisabled: controller.isInitializing || controller.loadFailed,
            backgroundColor: AppColors.primaryColor,
          );
        },
      ),
      body: GetBuilder<EditSkillsController>(
        id: GetBuilderIDs.editScreenInit,
        builder: (_) => controller.isInitializing
            ? const AppLoadingWidget()
            : controller.loadFailed
            ? AppErrorWidget(onRetry: controller.initEditor)
            : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: LocalKeys.kChooseFiveSkills.tr,
              style: AppTextStyles.englishSemiBold12,
            ),
            const Gap(8),
            const AppSearchField(),
            const Gap(12),
            GetBuilder<EditSkillsController>(
              id: GetBuilderIDs.skillsSelector,
              builder: (controller) {
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(
                    controller.selectedSkills.length,
                    (index) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p16,
                        vertical: AppPadding.p8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.whiteText,
                        borderRadius: BorderRadius.all(Radius.circular(10.r)),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppText(
                            text:
                                controller.selectedSkills[index].keyword ?? "",
                            style: AppTextStyles.englishRegular12,
                          ),
                          const Gap(8),
                          InkWell(
                            onTap: () {
                              controller.onRemoveSkill(
                                controller.selectedSkills[index],
                              );
                            },
                            child: Icon(Icons.close, size: 18.spMin),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      ),
      ),
    );
  }
}
