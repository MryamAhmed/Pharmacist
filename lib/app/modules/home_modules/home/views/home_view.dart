import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/core/widgets/app_error_widget.dart';
import 'package:job_finder/app/core/widgets/app_loading_widget.dart';
import 'package:job_finder/app/core/widgets/job_card_widget.dart';
import 'package:job_finder/app/modules/home_modules/home/views/widgets/complete_data_progress_widget.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../data/services/auth_service.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.refreshData,
      color: AppColors.primaryColor,
      child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: LocalKeys.kHello.tr,
                      style: AppTextStyles.english22w700,
                    ),
                    AppText(
                      text: controller.authService.userName ?? "",
                      style: AppTextStyles.english22w700,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              const Gap(8),
              InkWell(
                onTap: controller.navigateToNotifications,
                child: Assets.images.icons.notifications.svg(
                  height: 32.spMin,
                  width: 32.spMin,
                ),
              ),
            ],
          ),
          // Hidden once the profile is 100% complete.
          GetBuilder<AuthService>(
            id: GetBuilderIDs.profileCompletion,
            builder: (authService) {
              // Nothing to say about completion until the profile is loaded.
              final int? percentage =
                  authService.profileDetailsModel?.completionPercentage;
              if (percentage == null || percentage >= 100) return const Gap(24);
              return const Column(
                children: [
                  Gap(24),
                  CompleteDataProgressWidget(),
                  Gap(16),
                ],
              );
            },
          ),
          GetBuilder<HomeController>(
            id: GetBuilderIDs.recentJobs,
            builder: (controller) => controller.isLoadingJobs
                ? const AppLoadingWidget()
                : controller.loadFailed &&
                      (controller.jobsList?.data?.isEmpty ?? true)
                ? AppErrorWidget(onRetry: controller.getJobs)
                : controller.jobsList?.data?.isEmpty ?? true
                ? Center(
                    child: AppText(
                      text: LocalKeys.kNoJobsFound.tr,
                      style: AppTextStyles.englishRegular14,
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: LocalKeys.kRecentJobList.tr,
                            style: AppTextStyles.englishBold16,
                          ),
                          InkWell(
                            onTap: controller.navigateToAllJobs,
                            child: AppText(
                              text: LocalKeys.kViewAll.tr,
                              style: AppTextStyles.englishRegular13Underline,
                            ),
                          ),
                        ],
                      ),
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
                                  false,
                            );
                          },
                          child: JobCardWidget(
                            job: controller.jobsList!.data![index],
                            onSave: () {
                              controller.toggleSaveJob(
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
