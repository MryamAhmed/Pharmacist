import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/values/app_colors.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/app_values.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../../../../data/models/skill_model.dart';
import '../../controllers/profile_controller.dart';
import 'edit_item_widget.dart';

class SkillsCardWidget extends GetView<ProfileController> {
  const SkillsCardWidget({super.key, required this.skills});
  final List<SkillModel>? skills;
  @override
  Widget build(BuildContext context) {
    return EditItemWidget(
      title: LocalKeys.kSkills.tr,
      icon: Assets.images.icons.skills.path,
      onTapEdit: controller.onTapEditSkills,
      child: (skills?.isNotEmpty ?? false)
          ? Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: List.generate(
                skills!.length,
                (index) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p16,
                    vertical: AppPadding.p8,
                  ),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: AppColors.borderColor,
                  ),
                  child: AppText(
                    text: skills![index].keyword ?? "",
                    style: AppTextStyles.englishRegular12,
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
