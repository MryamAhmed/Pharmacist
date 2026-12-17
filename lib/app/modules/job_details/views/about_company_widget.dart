import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/data/models/pharmacy_details_model.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/company_gellery_widget.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/title_description_widget.dart';
import 'package:job_finder/app/modules/job_details/views/widgets/worker_review_widget.dart';
import 'package:link_text/link_text.dart';

import '../../../core/values/localization/local_keys.dart';
import '../controllers/job_details_controller.dart';

class AboutCompanyWidget extends GetView<JobDetailsController> {
  const AboutCompanyWidget({super.key, required this.pharmacyDetailsModel});
  final PharmacyDetailsModel? pharmacyDetailsModel;
  @override
  Widget build(BuildContext context) {
    return pharmacyDetailsModel == null
        ? const SizedBox()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleDescriptionWidget(
                title: LocalKeys.kAboutCompany.tr,
                description: pharmacyDetailsModel!.about,
              ),
              const Gap(16),
              if (pharmacyDetailsModel!.website != null &&
                  pharmacyDetailsModel!.website!.isNotEmpty) ...[
                TitleDescriptionWidget(
                  title: LocalKeys.kWebsite.tr,
                  descriptionWidget: LinkText(pharmacyDetailsModel!.website!),
                ),
                const Gap(16),
              ],
              TitleDescriptionWidget(
                title: LocalKeys.kIndustry.tr,
                description: pharmacyDetailsModel!.industry,
              ),
              const Gap(16),
              TitleDescriptionWidget(
                title: LocalKeys.kEmployeeSize.tr,
                description: "${pharmacyDetailsModel!.employeeSize}",
              ),
              const Gap(16),
              TitleDescriptionWidget(
                title: LocalKeys.kHeadOffice.tr,
                description: pharmacyDetailsModel!.headOffice,
              ),
              const Gap(16),
              TitleDescriptionWidget(
                title: LocalKeys.kType.tr,
                description: pharmacyDetailsModel!.type,
              ),
              const Gap(16),
              TitleDescriptionWidget(
                title: LocalKeys.kSince.tr,
                description: pharmacyDetailsModel!.since,
              ),
              const Gap(16),
              TitleDescriptionWidget(
                title: LocalKeys.kSpecialization.tr,
                description: pharmacyDetailsModel!.specialization,
              ),
              const Gap(16),
              if (pharmacyDetailsModel!.gallrey?.isNotEmpty ?? false) ...[
                TitleDescriptionWidget(
                  title: LocalKeys.kCompanyGallery.tr,
                  descriptionWidget: const CompanyGelleryWidget(),
                ),
                const Gap(16),
              ],

              if (pharmacyDetailsModel!.ratings != null) ...[
                ListView.builder(
                  itemBuilder: (context, index) => TitleDescriptionWidget(
                    title: LocalKeys.kWorkersReviews.tr,
                    descriptionWidget: WorkerReviewWidget(
                      rating: pharmacyDetailsModel!.ratings![index],
                    ),
                  ),
                  itemCount: pharmacyDetailsModel!.ratings!.length,
                  shrinkWrap: true,
                ),
              ],
            ],
          );
  }
}
