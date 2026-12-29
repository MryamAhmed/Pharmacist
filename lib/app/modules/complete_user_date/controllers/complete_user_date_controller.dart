import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/experience_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/controllers/profile_details_controller.dart';
import 'package:job_finder/app/modules/complete_user_date/views/widgets/education_details_widget.dart';
import 'package:job_finder/app/modules/complete_user_date/views/widgets/experience_details_widget.dart';
import 'package:job_finder/app/modules/complete_user_date/views/widgets/profile_details_widget.dart';

import '../../../core/values/localization/get_builder_ids.dart';
import '../../../routes/app_pages.dart';
import 'education_details_controller.dart';

class CompleteUserDateController extends GetxController {
  final profileDetailsController = Get.find<ProfileDetailsController>();
  final educationDetailsController = Get.find<EducationDetailsController>();
  final experienceDetailsController = Get.find<ExperienceDetailsController>();

  final List<Widget> steps = [
    const ProfileDetailsWidget(),
    const EducationDetailsWidget(),
    const ExperienceDetailsWidget(),
  ];
  int currentStep = 0;
  List<GlobalKey<FormState>> formKeys = [
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
  ];
  bool isNextLoading = false;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> goNextStep() async {
    final form = formKeys[currentStep].currentState;

    if (form == null || !form.validate()) return;
    if (isNextLoading) return;
    bool canContinue = false;

    try {
      isNextLoading = true;
      update([GetBuilderIDs.completeUserDateHorizontalStepper]);

      switch (currentStep) {
        case 0:
          canContinue = await profileDetailsController.onTapSave();
          break;

        case 1:
          canContinue = await educationDetailsController.onTapSave();
          break;

        case 2:
          canContinue = await experienceDetailsController.onTapSave();
          break;
      }

      if (!canContinue) return;

      if (currentStep < steps.length - 1) {
        currentStep++;
      } else {
        finishForm();
      }
    } finally {
      isNextLoading = false;
      update([GetBuilderIDs.completeUserDateHorizontalStepper]);
    }
  }

  void goBackStep() {
    // Leaving the step while it saves would advance from the wrong one.
    if (isNextLoading) return;
    if (currentStep > 0) {
      currentStep--;
      update([GetBuilderIDs.completeUserDateHorizontalStepper]);
    }
  }

  void skip() {
    if (isNextLoading) return;
    finishForm();
  }

  void finishForm() {
    Get.offNamedUntil(Routes.APP_NAVIGATION, (route) => false);
  }
}
