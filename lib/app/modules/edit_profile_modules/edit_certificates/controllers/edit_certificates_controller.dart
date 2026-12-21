import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';

import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/utliz/pick_date_util.dart';
import '../../../../core/utliz/upload_files_util.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../data/models/certificate_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../routes/app_pages.dart';

class EditCertificatesController extends GetxController {
  final AuthService authService = Get.find<AuthService>();
  final ProfileProvider profileProvider = Get.find<ProfileProvider>();
  List<CertificateModel> certificates = [];
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController certificateNameController = TextEditingController();
  TextEditingController certificateDateController = TextEditingController();
  FocusNode certificateNameFocusNode = FocusNode();
  FocusNode certificateDateFocusNode = FocusNode();
  DateTime? certificateDate;
  PlatformFile? certificateFile;
  bool getCertificateLoading = false;
  bool addCertificateLoading = false;
  List<File?> certificateFiles = [];
  @override
  void onInit() {
    super.onInit();
    getCurrentCertificates();
  }

  void getCurrentCertificates() async {
    try {
      getCertificateLoading = true;
      update([GetBuilderIDs.certificatesView]);
      // Cached profile: no network round trip before showing the list.
      certificates = List.of(
        authService.profileDetailsModel?.certificates ?? [],
      );
      await setCertificateFiles();
    } catch (e) {
      log(e.toString());
    } finally {
      getCertificateLoading = false;
      update([GetBuilderIDs.certificatesView]);
    }
  }

  Future<void> setCertificateFiles() async {
    certificateFiles = await Future.wait(
      certificates.map((c) async {
        if (c.file != null) {
          return await UploadFilesUtils.base64ToFile(c.file!);
        }
        return null;
      }),
    );
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void pickCertificateDate() {
    certificateDateFocusNode.unfocus();
    PickDateUtil.pickDate(
      initialDate: certificateDate,
      lastDate: DateTime.now(),
      resultCallBack: (date) {
        certificateDate = date;
        certificateDateController.text = DateFormatter.formatStringDateLong(
          date: date,
        );
      },
      context: Get.context!,
    );
  }

  Future<void> pickCertificateFile() async {
    try {
      certificateFile = (await UploadFilesUtils.uploadFile())?.first;
      update([GetBuilderIDs.newCertificateFile]);
    } catch (e) {
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    }
  }

  void addCertificate() async {
    if (formKey.currentState!.validate()) {
      if (certificateFile == null || certificateFile!.path == null) {
        showCustomSnackBar(title: LocalKeys.kCertificateIsRequired.tr);
        return;
      }
      final base64DataUrl = await UploadFilesUtils.platformFileToBase64DataUrl(
        certificateFile!,
      );
      if (base64DataUrl == null) {
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
        return;
      }
      certificates.add(
        CertificateModel(
          name: certificateNameController.text,
          file: base64DataUrl,
          date: certificateDate?.toIso8601String(),
          id: '1',
        ),
      );
      await setCertificateFiles();

      update([GetBuilderIDs.certificatesView]);
      certificateNameController.clear();
      certificateDateController.clear();
      certificateFile = null;
      Get.back();
    }
  }

  void deleteCertificateFile() {
    certificateFile = null;
    update([GetBuilderIDs.newCertificateFile]);
  }

  Future<void> deleteCertificate(int index) async {
    certificates.removeAt(index);
    await setCertificateFiles();
    update([GetBuilderIDs.certificatesView]);
  }

  void onTapAddCertificate() {
    Get.toNamed(Routes.ADD_CERTIFICATE);
  }

  void onTapSave() async {
    if (certificates.isEmpty) return;
    try {
      addCertificateLoading = true;
      update([GetBuilderIDs.certificatesSaveButton]);
      final result = await profileProvider.updateCertificates(
        certificatesList: certificates,
      );
      if (result.success) {
        Get.back(result: true);
      }
      showCustomSnackBar(title: result.message, isError: !result.success);
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    } finally {
      addCertificateLoading = false;
      update([GetBuilderIDs.certificatesSaveButton]);
    }
  }
}
