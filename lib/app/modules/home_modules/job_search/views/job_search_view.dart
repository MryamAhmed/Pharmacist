import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/values/app_text_style.dart';
import '../../../../core/values/app_values.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading_widget.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/chip_widget.dart';
import '../../../../core/widgets/empty_widget.dart';
import '../../../../core/widgets/job_card_widget.dart';
import '../controllers/job_search_controller.dart';

class JobSearchView extends GetView<JobSearchController> {
  const JobSearchView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            AppText(
              text: LocalKeys.kRecentJobList.tr,
              style: AppTextStyles.englishBold16,
            ),
            const Spacer(),
            GetBuilder<JobSearchController>(
              id: GetBuilderIDs.jobSortButton,
              builder: (controller) => InkWell(
                onTap: controller.toggleSortOrder,
                // Flipped vertically for the reversed order.
                child: Transform.flip(
                  flipY: controller.isReversed,
                  child: Assets.images.icons.sort.svg(
                    height: 24.spMin,
                    width: 24.spMin,
                  ),
                ),
              ),
            ),
            const Gap(8),
            InkWell(
              onTap: controller.navigateToSetFilter,
              child: Assets.images.icons.filter.svg(
                height: 24.spMin,
                width: 24.spMin,
              ),
            ),
          ],
        ),
        // Chips only exist for the filters the user applied; tap one to drop
        // it and search again without it.
        GetBuilder<JobSearchController>(
          id: GetBuilderIDs.quickFiltersList,
          builder: (controller) {
            final filters = controller.activeFilters;
            if (filters.isEmpty) return const Gap(8);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: AppPadding.p12),
              child: SizedBox(
                height: 41.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: filters.length,
                  separatorBuilder: (context, index) => const Gap(8),
                  itemBuilder: (context, index) {
                    final item = filters[index];
                    return InkWell(
                      onTap: () => controller.removeFilter(item),
                      child: ChipWidget(
                        backgroundColor: AppColors.primaryColor,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppText(
                              text: item.label,
                              style: AppTextStyles.englishRegular12White,
                            ),
                            const Gap(6),
                            Icon(
                              Icons.close,
                              size: 14.spMin,
                              color: AppColors.whiteText,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
        Expanded(
          child: GetBuilder<JobSearchController>(
            id: GetBuilderIDs.recentJobs,
            builder: (controller) {
              if (controller.isLoadingJobs) return const AppLoadingWidget();
              final jobs = controller.jobsList?.data ?? [];
              return RefreshIndicator(
                onRefresh: () => controller.getJobs(showLoader: false),
                color: AppColors.primaryColor,
                child: jobs.isEmpty && controller.loadFailed
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 400.h,
                            child: AppErrorWidget(onRetry: controller.getJobs),
                          ),
                        ],
                      )
                    : jobs.isEmpty
                    // Scrollable so pull-to-refresh also works when empty.
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 400.h,
                            child: Center(
                              child: EmptyWidget(
                                title: LocalKeys.kNoJobsFound.tr,
                                image: Assets.images.icons.emptyImage.path,
                              ),
                            ),
                          ),
                        ],
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppPadding.p8,
                        ),
                        itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            controller.navigateToJobDetails(
                              jobs[index].id,
                              isSaved: jobs[index].isSaved ?? false,
                            );
                          },
                          child: JobCardWidget(
                            job: jobs[index],
                            onSave: () => controller.toggleSaveJob(jobs[index]),
                          ),
                        ),
                        separatorBuilder: (context, index) => const Gap(16),
                        itemCount: jobs.length,
                      ),
              );
            },
          ),
        ),
      ],
    );
  }
}
