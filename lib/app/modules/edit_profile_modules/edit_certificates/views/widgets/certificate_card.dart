import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/data/models/certificate_model.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../core/utliz/upload_files_util.dart';
import '../../../../../core/values/app_text_style.dart';
import '../../../../../core/widgets/app_text.dart';

class CertificateCard extends StatelessWidget {
  const CertificateCard({
    super.key,
    required this.certificate,
    required this.certificateFile,
    required this.onDeleteFile,
  });
  final CertificateModel certificate;
  final File? certificateFile;
  final VoidCallback onDeleteFile;

  /// The certificate's own name; the decoded copy has a generated one.
  String get _fileName {
    final extension = certificateFile!.path.split('.').last;
    return "${certificate.name ?? ''}.$extension";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.whiteText,
        boxShadow: const [
          BoxShadow(
            color: AppColors.blackOpacity10,
            offset: Offset(0, 1),
            blurRadius: 2,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: certificate.name ?? "",
                      style: AppTextStyles.englishBold14,
                    ),
                    AppText(
                      text: DateFormatter.formatStringDateLong(
                        stringDate: certificate.date,
                      ),
                      style: AppTextStyles.englishRegular12,
                    ),
                  ],
                ),
              ),
              const Gap(8),
              GestureDetector(
                onTap: onDeleteFile,
                child: Assets.images.icons.delete.svg(
                  height: 24.spMin,
                  width: 24.spMin,
                ),
              ),
            ],
          ),
          // Nothing to describe when the file could not be decoded.
          if (certificateFile != null) ...[
          const Gap(12),
          Container(
            padding: const EdgeInsets.all(AppPadding.p16),
            decoration: BoxDecoration(
              color: AppColors.blur300Color,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Row(
              children: [
                Assets.images.icons.pdfIcon.svg(
                  height: 44.spMin,
                  width: 33.spMin,
                  fit: BoxFit.fill,
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: _fileName,
                        style: AppTextStyles.englishSemiBold12,
                      ),
                      const Gap(4),
                      AppText(
                        text: UploadFilesUtils.formatFileSize(
                          certificateFile!.lengthSync(),
                        ),
                        style: AppTextStyles.englishRegular12LabelBlackColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ],
        ],
      ),
    );
  }
}
