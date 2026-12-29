import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/values/localization/local_keys.dart';
import '../../../../../core/widgets/app_text.dart';
import '../../../../../data/models/certificate_model.dart';
import '../../controllers/profile_controller.dart';
import 'edit_item_widget.dart';

class CertificatesCardWidget extends GetView<ProfileController> {
  const CertificatesCardWidget({super.key, required this.certificateList});
  final List<CertificateModel>? certificateList;
  @override
  Widget build(BuildContext context) {
    return EditItemWidget(
      title: LocalKeys.kCertificates.tr,
      icon: Assets.images.icons.certificates.path,
      onTapEdit: controller.onTapEditCertificates,
      child: (certificateList?.isNotEmpty ?? false)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (index, certificate) in certificateList!.indexed) ...[
                  if (index > 0) const Gap(12),
                  AppText(
                    text: certificate.name ?? "",
                    style: AppTextStyles.englishBold14,
                  ),
                  const Gap(8),
                  AppText(
                    text: DateFormatter.getYear(certificate.date),
                    style: AppTextStyles.englishRegular14,
                  ),
                ],
              ],
            )
          : null,
    );
  }
}
