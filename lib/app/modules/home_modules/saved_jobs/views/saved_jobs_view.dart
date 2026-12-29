import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/empty_widget.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading_widget.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/job_card_widget.dart';
import '../controllers/saved_jobs_controller.dart';

class SavedJobsView extends GetView<SavedJobsController> {
  const SavedJobsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => controller.getSavedJobs(silent: true),
      color: AppColors.primaryColor,
      child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: LocalKeys.kSavedJobList.tr,
            style: AppTextStyles.englishBold16,
          ),
          const Gap(4),
          GetBuilder<SavedJobsController>(
            id: GetBuilderIDs.savedJobs,
            builder: (controller) => controller.isLoadingJobs
                ? const AppLoadingWidget()
                : controller.loadFailed &&
                      (controller.jobsList?.data?.isEmpty ?? true)
                ? AppErrorWidget(onRetry: controller.getSavedJobs)
                : controller.jobsList?.data?.isEmpty ?? true
                ? EmptyWidget(
                    title: LocalKeys.kNoSavings.tr,
                    description: LocalKeys.kNoSavedJobsMessage.tr,
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListView.separated(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppPadding.p16,
                        ),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            controller.navigateToJobDetails(
                              controller.jobsList!.data![index].id,
                              isSaved:
                                  controller.jobsList!.data![index].isSaved ??
                                  true,
                            );
                          },
                          child: JobCardWidget(
                            job: controller.jobsList!.data![index],
                            onSave: () {
                              controller.unSaveJob(
                                controller.jobsList!.data![index],
                              );
                            },
                          ),
                        ),
                        separatorBuilder: (context, index) => const Gap(16),
                        itemCount: controller.jobsList!.data!.length,
                      ),
                    ],
                  ),
          ),
        ],
      ),
      ),
    );
  }
}
