import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/widgets/app_scaffold.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../core/helpers/string_validators.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_constants.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/widgets/App_button.dart';
import '../../../../core/widgets/app_textfield.dart';
import '../../../../core/widgets/upload_file_widget.dart';
import '../../shared/profile_editor.dart';
import '../controllers/edit_certificates_controller.dart';

class AddCertificateView extends GetView<EditCertificatesController> {
  const AddCertificateView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return LeaveGuard(
      onLeave: controller.requestLeaveDraft,
      child: AppScaffold(
      onBack: controller.requestLeaveDraft,
      showAppBar: true,
      appBarTitle: LocalKeys.kAddCertificate.tr,
      bottomNavigationBar: GetBuilder<EditCertificatesController>(
        id: GetBuilderIDs.newCertificateFile,
        builder: (controller) => AppButton(
          text: LocalKeys.kAdd.tr,
          onPressed: controller.addCertificate,
          isLoading: controller.isAddingCertificate,
          backgroundColor: AppColors.primaryColor,
        ),
      ),
      body: Form(
        key: controller.formKey,
        child: Column(
          children: [
            AppTextField(
              labelText: LocalKeys.kCertificateName.tr,
              hintText: LocalKeys.kName.tr,
              fillColor: AppColors.whiteText,
              controller: controller.certificateNameController,
              keyboardType: TextInputType.name,
              focusNode: controller.certificateNameFocusNode,
              validator: (value) {
                return StringValidators.validateEmpty(value);
              },
            ),
            const Gap(12),
            AppTextField(
              labelText: LocalKeys.kDate.tr,
              hintText: AppConstants.dateHint,
              fillColor: AppColors.whiteText,
              controller: controller.certificateDateController,
              focusNode: controller.certificateDateFocusNode,
              readOnly: true,
              onTap: () => controller.pickCertificateDate(),
              validator: (value) {
                return StringValidators.validateEmpty(value);
              },
              suffixIcon: Assets.images.icons.calendarIcon.svg(
                width: 20.spMin,
                height: 20.spMin,
                colorFilter: const ColorFilter.mode(
                  AppColors.blackText,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const Gap(12),
            GetBuilder<EditCertificatesController>(
              id: GetBuilderIDs.newCertificateFile,
              builder: (context) {
                return UploadFileWidget(
                  uploadTitle: LocalKeys.kUploadCertificate.tr,
                  file: controller.certificateFile,
                  onTapUploadFile: () => controller.pickCertificateFile(),
                  onDeleteFile: () => controller.deleteCertificateFile(),
                );
              },
            ),
          ],
        ),
      ),
      ),
    );
  }
}
