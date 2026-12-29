import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_colors.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../gen/assets.gen.dart';
import '../../routes/app_pages.dart';
import '../enums/image_types.dart';
import '../values/localization/route_parameters.dart';

class UploadPhotoWidget extends StatelessWidget {
  const UploadPhotoWidget({
    super.key,
    required this.file,
    required this.onTapUploadFile,
    required this.onDeleteFile,
  });
  final PlatformFile? file;
  final Function() onTapUploadFile;
  final Function() onDeleteFile;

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
                      text: LocalKeys.kUploadProfilePhoto.tr,
                      style: AppTextStyles.englishRegular12,
                    ),
                  ],
                ),
              ),
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Container(
                  width: 120.spMin,
                  height: 120.spMin,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.mediumGray, width: 1),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      if (file?.path != null) {
                        Get.toNamed(
                          Routes.PREVIEW_IMAGE,
                          arguments: {
                            RouteParameters.imageUrl: file!.path,
                            RouteParameters.imageType: ImageTypes.file,
                          },
                        );
                      }
                    },
                    child: ClipOval(
                      child: Image.file(
                        File(file!.path!),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image_outlined),
                      ),
                    ),
                  ),
                ),
              ),
              const Gap(8),
              InkWell(
                onTap: onDeleteFile,
                child: AppText(
                  text: LocalKeys.kDelete.tr.toUpperCase(),
                  style: AppTextStyles.englishRegular12Red,
                ),
              ),
            ],
          );
  }
}
