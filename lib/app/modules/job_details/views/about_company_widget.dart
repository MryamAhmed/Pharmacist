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
    final pharmacy = pharmacyDetailsModel;
    if (pharmacy == null) return const SizedBox();
    final website = pharmacy.website?.trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ..._row(LocalKeys.kAboutCompany.tr, pharmacy.about),
        if (website.isNotEmpty) ...[
          TitleDescriptionWidget(
            title: LocalKeys.kWebsite.tr,
            descriptionWidget: LinkText(_withScheme(website)),
          ),
          const Gap(16),
        ],
        ..._row(LocalKeys.kIndustry.tr, pharmacy.industry),
        ..._row(LocalKeys.kEmployeeSize.tr, pharmacy.employeeSize),
        ..._row(LocalKeys.kHeadOffice.tr, pharmacy.headOffice),
        ..._row(LocalKeys.kType.tr, pharmacy.type),
        ..._row(LocalKeys.kSince.tr, pharmacy.since),
        ..._row(LocalKeys.kSpecialization.tr, pharmacy.specialization),
        if (pharmacy.gallrey?.isNotEmpty ?? false) ...[
          TitleDescriptionWidget(
            title: LocalKeys.kCompanyGallery.tr,
            descriptionWidget: const CompanyGelleryWidget(),
          ),
          const Gap(16),
        ],
        if (pharmacy.ratings?.isNotEmpty ?? false)
          TitleDescriptionWidget(
            title: LocalKeys.kWorkersReviews.tr,
            descriptionWidget: Column(
              children: [
                for (final rating in pharmacy.ratings!) ...[
                  WorkerReviewWidget(rating: rating),
                  const Gap(12),
                ],
              ],
            ),
          ),
      ],
    );
  }

  /// A titled row, left out when there is nothing to show.
  List<Widget> _row(String title, String? value) => [
    if (value != null && value.trim().isNotEmpty) ...[
      TitleDescriptionWidget(title: title, description: value),
      const Gap(16),
    ],
  ];

  /// [LinkText] only makes addresses with a scheme tappable.
  String _withScheme(String url) =>
      RegExp(r'^https?://', caseSensitive: false).hasMatch(url)
      ? url
      : 'https://$url';
}
