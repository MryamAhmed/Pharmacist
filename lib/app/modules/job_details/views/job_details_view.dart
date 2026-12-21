import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/App_button.dart';
import 'package:job_finder/app/core/widgets/app_loading_widget.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';
import 'package:job_finder/app/modules/job_details/views/about_company_widget.dart';
import 'package:job_finder/app/modules/job_details/views/about_job_widget.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/job_details_bottom_nav_bar.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/job_header_widget.dart';

import '../../../core/widgets/app_text.dart';
import '../controllers/job_details_controller.dart';

class JobDetailsView extends GetView<JobDetailsController> {
  const JobDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showAppBar: true,
      bodyPadding: EdgeInsets.zero,
      bottomNavigationBar: const JobDetailsBottomNavBar(),
      body: SingleChildScrollView(
        child: GetBuilder<JobDetailsController>(
          id: GetBuilderIDs.jobDetailsView,
          builder: (controller) {
            return controller.getDetailsIsLoading
                ? const AppLoadingWidget()
                : controller.jobDetailsResponseModel == null
                ? Center(
                    child: AppText(
                      text: LocalKeys.kNoDataToShow.tr,
                      style: AppTextStyles.englishRegular14,
                    ),
                  )
                : Column(
                    children: [
                      JobHeaderWidget(job: controller.jobDetailsResponseModel!),
                      Padding(
                        padding: const EdgeInsets.all(AppPadding.p24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GetBuilder<JobDetailsController>(
                              id: GetBuilderIDs.currentDetailsType,
                              builder: (controller) {
                                final bool isJob =
                                    controller.currentDetails == 0;
                                return Row(
                                  children: [
                                    Expanded(
                                      child: AppButton(
                                        text: LocalKeys.kJob.tr,
                                        onPressed: () {
                                          controller.setCurrentDetails(0);
                                        },
                                        elevation: 0,

                                        backgroundColor: isJob
                                            ? AppColors.primaryColor
                                            : AppColors.blueBgCoLor,
                                        textStyle: isJob
                                            ? AppTextStyles
                                                  .englishRegular14White
                                            : AppTextStyles.englishRegular14,
                                      ),
                                    ),
                                    const Gap(8),
                                    Expanded(
                                      child: AppButton(
                                        text: LocalKeys.kCompany.tr,
                                        onPressed: () {
                                          controller.setCurrentDetails(1);
                                        },
                                        elevation: 0,
                                        backgroundColor: isJob
                                            ? AppColors.blueBgCoLor
                                            : AppColors.primaryColor,
                                        textStyle: isJob
                                            ? AppTextStyles.englishRegular14
                                            : AppTextStyles
                                                  .englishRegular14White,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            const Gap(16),
                            GetBuilder<JobDetailsController>(
                              id: GetBuilderIDs.currentDetailsType,
                              builder: (controller) {
                                return controller.currentDetails == 0
                                    ? AboutJobWidget(
                                        jobDetails: controller
                                            .jobDetailsResponseModel!
                                            .job,
                                      )
                                    : AboutCompanyWidget(
                                        pharmacyDetailsModel: controller
                                            .jobDetailsResponseModel!
                                            .pharmacy,
                                      );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
          },
        ),
      ),
    );
  }
}
