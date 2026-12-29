import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:job_finder/app/core/utliz/date_formatter.dart';
import 'package:job_finder/app/data/providers/profile_provider.dart';

import '../../../../core/utliz/close_route.dart';
import '../../../../core/utliz/custom_snackbar.dart';
import '../../../../core/utliz/pick_date_util.dart';
import '../../../../core/utliz/upload_files_util.dart';
import '../../../../core/values/localization/get_builder_ids.dart';
import '../../../../core/values/localization/local_keys.dart';
import '../../../../data/models/certificate_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../routes/app_pages.dart';
import '../../shared/profile_editor.dart';

class EditCertificatesController extends GetxController
    with ProfileEditorMixin {
  @override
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
  bool isAddingCertificate = false;

  /// Decoded copies of [certificates], in the same order.
  List<File?> certificateFiles = [];

  @override
  String get saveButtonId => GetBuilderIDs.certificatesSaveButton;

  @override
  Object? get formValues => certificates.map(identityHashCode).toList();

  @override
  void onInit() {
    super.onInit();
    initEditor();
  }

  @override
  Future<bool> loadForm() async {
    // Cached profile: no network round trip before showing the list.
    certificates = List.of(
      authService.profileDetailsModel?.certificates ?? [],
    );
    await setCertificateFiles();
    return true;
  }

  Future<void> setCertificateFiles() async {
    certificateFiles = List.of(
      await Future.wait(
        certificates.map((c) async {
          if (c.file == null) return null;
          return UploadFilesUtils.base64ToFile(c.file!);
        }),
      ),
    );
  }

  @override
  void onClose() {
    for (final file in certificateFiles) {
      UploadFilesUtils.deleteTempFile(file);
    }
    certificateNameController.dispose();
    certificateDateController.dispose();
    certificateNameFocusNode.dispose();
    certificateDateFocusNode.dispose();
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

  Future<void> addCertificate() async {
    if (isAddingCertificate || !formKey.currentState!.validate()) return;
    if (certificateFile == null || certificateFile!.path == null) {
      showCustomSnackBar(title: LocalKeys.kCertificateIsRequired.tr);
      return;
    }
    isAddingCertificate = true;
    update([GetBuilderIDs.newCertificateFile]);
    try {
      final base64DataUrl = await UploadFilesUtils.platformFileToBase64DataUrl(
        certificateFile!,
      );
      if (base64DataUrl == null) {
        showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
        return;
      }
      final file = await UploadFilesUtils.base64ToFile(base64DataUrl);
      if (isClosed) return;
      certificates.add(
        CertificateModel(
          name: certificateNameController.text,
          file: base64DataUrl,
          date: certificateDate?.toIso8601String(),
          id: '1',
        ),
      );
      certificateFiles.add(file);
      update([GetBuilderIDs.certificatesView]);
      closeRoute();
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
    } finally {
      isAddingCertificate = false;
      if (!isClosed) update([GetBuilderIDs.newCertificateFile]);
    }
  }

  void deleteCertificateFile() {
    certificateFile = null;
    update([GetBuilderIDs.newCertificateFile]);
  }

  Future<void> deleteCertificate(CertificateModel certificate) async {
    if (isSaving) return;
    if (!await askToConfirm(
      LocalKeys.kDeleteCertificateMessage.tr,
      LocalKeys.kDelete.tr,
    )) {
      return;
    }
    final index = certificates.indexOf(certificate);
    if (index < 0) return;
    certificates.removeAt(index);
    final file = index < certificateFiles.length
        ? certificateFiles.removeAt(index)
        : null;
    update([GetBuilderIDs.certificatesView]);
    await UploadFilesUtils.deleteTempFile(file);
  }

  /// Starts a new, empty certificate.
  void resetDraft() {
    certificateNameController.clear();
    certificateDateController.clear();
    certificateDate = null;
    certificateFile = null;
  }

  bool get hasDraft =>
      certificateNameController.text.isNotEmpty ||
      certificateDate != null ||
      certificateFile != null;

  void onTapAddCertificate() {
    resetDraft();
    Get.toNamed(Routes.ADD_CERTIFICATE);
  }

  /// Back from the "add certificate" screen.
  Future<void> requestLeaveDraft() async {
    if (isAddingCertificate) return;
    if (hasDraft &&
        !await askToConfirm(
          LocalKeys.kDiscardChangesMessage.tr,
          LocalKeys.kDiscard.tr,
        )) {
      return;
    }
    closeRoute();
  }

  Future<void> onTapSave() async {
    // An empty list is sent too: it removes the last certificate.
    await runSave(
      () => profileProvider.updateCertificates(certificatesList: certificates),
    );
  }
}
