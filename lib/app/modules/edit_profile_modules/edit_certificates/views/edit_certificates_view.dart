import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/app_text_style.dart';
import 'package:job_finder/app/core/values/localization/get_builder_ids.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_loading_widget.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';
import 'package:job_finder/app/core/widgets/app_text.dart';

import '../../../../core/values/app_colors.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../shared/profile_editor.dart';
import '../controllers/edit_certificates_controller.dart';
import 'widgets/certificate_card.dart';

class EditCertificatesView extends GetView<EditCertificatesController> {
  const EditCertificatesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return LeaveGuard(
      onLeave: controller.requestLeave,
      child: AppScaffold(
      onBack: controller.requestLeave,
      showAppBar: true,
      appBarTitle: LocalKeys.kCertificates.tr,
      bottomNavigationBar: GetBuilder<EditCertificatesController>(
        id: GetBuilderIDs.certificatesSaveButton,
        builder: (controller) {
          return AppButton(
            text: LocalKeys.kSave.tr,
            onPressed: controller.onTapSave,
            isLoading: controller.isSaving,
            isDisabled: controller.isInitializing || controller.loadFailed,
            backgroundColor: AppColors.primaryColor,
          );
        },
      ),
      body: GetBuilder<EditCertificatesController>(
        id: GetBuilderIDs.editScreenInit,
        builder: (_) => controller.isInitializing
            ? const AppLoadingWidget()
            : controller.loadFailed
            ? AppErrorWidget(onRetry: controller.initEditor)
            : SingleChildScrollView(
        child: GetBuilder<EditCertificatesController>(
          id: GetBuilderIDs.certificatesView,
          builder: (controller) {
            return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) => CertificateCard(
                          certificate: controller.certificates[index],
                          onDeleteFile: () {
                            controller.deleteCertificate(
                              controller.certificates[index],
                            );
                          },
                          certificateFile:
                              controller.certificateFiles.length > index
                              ? controller.certificateFiles[index]
                              : null,
                        ),
                        separatorBuilder: (context, index) => const Gap(16),
                        itemCount: controller.certificates.length,
                      ),
                      const Gap(16),
                      InkWell(
                        onTap: controller.onTapAddCertificate,
                        child: AppText(
                          text: "+ ${LocalKeys.kAddCertificate.tr}",
                          style: AppTextStyles.englishRegular13Underline,
                        ),
                      ),
                    ],
                  );
          },
        ),
      ),
      ),
      ),
    );
  }
}
