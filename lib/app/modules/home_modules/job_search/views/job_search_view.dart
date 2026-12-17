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
            InkWell(
              onTap: () {},
              child: Assets.images.icons.sort.svg(
                height: 24.spMin,
                width: 24.spMin,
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
        const Gap(16),
        SizedBox(
          height: 41.h,
          child: Row(
            children: [
              InkWell(
                onTap: controller.navigateToSetFilter,
                child: ChipWidget(
                  child: Assets.images.icons.setFiltersIcon.svg(),
                  backgroundColor: AppColors.primaryColor,
                ),
              ),
              const Gap(8),
              Expanded(
                child: GetBuilder<JobSearchController>(
                  id: GetBuilderIDs.quickFiltersList,
                  builder: (controller) {
                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final item = controller.quickFilters[index];
                        final bool isSelected = controller.isFilterSelected(
                          index,
                        );
                        final Widget child = (item is SvgGenImage)
                            ? item.svg(
                                colorFilter: ColorFilter.mode(
                                  isSelected
                                      ? AppColors.whiteText
                                      : AppColors.primaryColor,
                                  BlendMode.srcIn,
                                ),
                              )
                            : (item is String)
                            ? AppText(
                                text: item,
                                style: isSelected
                                    ? AppTextStyles.englishRegular12White
                                    : AppTextStyles
                                          .englishRegular12PrimaryColor,
                              )
                            : const SizedBox.shrink();

                        return InkWell(
                          onTap: () {
                            controller.setFilter(index);
                          },
                          child: ChipWidget(
                            child: child,
                            backgroundColor: isSelected
                                ? AppColors.primaryColor
                                : AppColors.blueBgCoLor,
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Gap(8),
                      itemCount: controller.quickFilters.length,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        const Gap(8),
        Expanded(
          child: GetBuilder<JobSearchController>(
            id: GetBuilderIDs.recentJobs,
            builder: (controller) => controller.isLoadingJobs
                ? const AppLoadingWidget()
                : controller.jobsList?.data?.isEmpty ?? true
                ? Center(
                    child: EmptyWidget(
                      title: LocalKeys.kNoJobsFound.tr,
                      image: Assets.images.icons.emptyImage.path,
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppPadding.p8,
                    ),
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        controller.navigateToJobDetails(
                          controller.jobsList!.data![index].id,
                        );
                      },
                      child: JobCardWidget(
                        job: controller.jobsList!.data![index],
                        onSave: () {
                          controller.saveJob(
                            controller.jobsList!.data![index].id!,
                          );
                        },
                      ),
                    ),
                    separatorBuilder: (context, index) => const Gap(16),
                    itemCount: controller.jobsList!.data!.length,
                  ),
          ),
        ),
      ],
    );
  }
}
