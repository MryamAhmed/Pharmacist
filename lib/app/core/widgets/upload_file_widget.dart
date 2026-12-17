import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/app_values.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../gen/assets.gen.dart';
import '../utliz/upload_files_util.dart';

class UploadFileWidget extends StatelessWidget {
  const UploadFileWidget({
    super.key,
    required this.file,
    required this.onTapUploadFile,
    required this.onDeleteFile,
    this.uploadTitle,
  });
  final PlatformFile? file;
  final Function() onTapUploadFile;
  final Function() onDeleteFile;
  final String? uploadTitle;
  @override
  Widget build(BuildContext context) {
    return file == null
        ? InkWell(
            onTap: onTapUploadFile,
            child: DottedBorder(
              options: RoundedRectDottedBorderOptions(
                radius: Radius.circular(16.r),
                color: AppColors.dottedBorderColor,
                dashPattern: const <double>[4, 2],
                strokeWidth: 0.5,
              ),
              child: Container(
                height: 75.h,
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Assets.images.icons.uploadIcon.svg(
                      height: 24.spMin,
                      width: 24.spMin,
                    ),
                    const Gap(12),
                    AppText(
                      text: uploadTitle ?? LocalKeys.kUploadFile.tr,
                      style: AppTextStyles.englishRegular12,
                    ),
                  ],
                ),
              ),
            ),
          )
        : DottedBorder(
            options: RoundedRectDottedBorderOptions(
              padding: EdgeInsets.zero,
              radius: Radius.circular(20.r),
              color: AppColors.dottedBorderColor,
              dashPattern: const <double>[3, 3],
              strokeWidth: 0.5,
            ),
            child: Container(
              padding: const EdgeInsets.all(AppPadding.p16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: AppColors.blur300Color,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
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
                              text: file!.name,
                              style: AppTextStyles.englishSemiBold12,
                            ),
                            const Gap(4),
                            AppText(
                              text: UploadFilesUtils.formatFileSize(file!.size),
                              style:
                                  AppTextStyles.englishRegular12LabelBlackColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),
                  InkWell(
                    onTap: onDeleteFile,

                    child: Row(
                      children: [
                        Assets.images.icons.delete.svg(
                          height: 20.spMin,
                          width: 20.spMin,
                        ),
                        const Gap(8),
                        AppText(
                          text: LocalKeys.kRemoveFile.tr,
                          style: AppTextStyles.englishRegular12Red,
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
