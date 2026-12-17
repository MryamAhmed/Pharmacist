import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/widgets/app_cached_image.dart';

import '../../controllers/job_details_controller.dart';

class CompanyGelleryWidget extends GetView<JobDetailsController> {
  const CompanyGelleryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return controller.jobDetailsResponseModel?.pharmacy?.gallrey?.isEmpty ??
            true
        ? const SizedBox()
        : SizedBox(
            height: 115.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount:
                  controller.jobDetailsResponseModel!.pharmacy!.gallrey!.length,

              itemBuilder: (context, index) {
                final String path = controller
                    .jobDetailsResponseModel!
                    .pharmacy!
                    .gallrey![index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(6.r),
                  child: AppImage(
                    imageUrl: path,
                    fit: BoxFit.fill,
                    width: 158.w,
                  ),
                );
              },
              separatorBuilder: (context, index) => const Gap(16),
            ),
          );
  }
}
