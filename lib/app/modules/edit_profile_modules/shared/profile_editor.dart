import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/exceptions/api_exception.dart';
import '../../../core/utliz/close_route.dart';
import '../../../core/utliz/custom_snackbar.dart';
import '../../../core/values/localization/get_builder_ids.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../core/widgets/dialogs/title_message_dialog.dart';
import '../../../data/models/api_response_model.dart';
import '../../../data/services/auth_service.dart';

typedef ConfirmAction =
    Future<bool> Function(String message, String confirmText);

Future<bool> showConfirmDialog(String message, String confirmText) async {
  final confirmed = await Get.dialog<bool>(
    TitleMessageDialog(
      needIcon: false,
      needTwoButtons: true,
      message: message,
      buttonText: confirmText,
      onButtonClick: () => closeRoute(true),
      onCancelButtonClick: () => closeRoute(false),
    ),
  );
  return confirmed ?? false;
}

/// Shared life cycle of the profile editors: they only open on a successfully
/// loaded profile, save once at a time and ask before dropping changes.
mixin ProfileEditorMixin on GetxController {
  AuthService get authService;

  /// The GetBuilder id of the Save button.
  String get saveButtonId;

  /// Fills the form from the loaded profile. Returns false when the options
  /// the form needs could not be loaded.
  Future<bool> loadForm();

  /// Everything the user can change (JSON encodable).
  Object? get formValues;

  /// True while a dependent list is loading.
  bool get isLoadingOptions => false;

  bool isInitializing = true;
  bool loadFailed = false;
  bool isSaving = false;
  ConfirmAction confirm = showConfirmDialog;
  bool _isConfirming = false;
  String? _savedValues;

  bool get canSave =>
      !isInitializing && !loadFailed && !isSaving && !isLoadingOptions;

  bool get hasUnsavedChanges =>
      !isInitializing &&
      !loadFailed &&
      _savedValues != null &&
      jsonEncode(formValues) != _savedValues;

  /// Also used to retry after a failure.
  Future<void> initEditor() async {
    isInitializing = true;
    loadFailed = false;
    update([GetBuilderIDs.editScreenInit, saveButtonId]);
    var loaded = false;
    try {
      // Saving from a missing or out of date profile would overwrite the
      // server data.
      if (authService.canEditProfile || await authService.getProfileData()) {
        loaded = await loadForm();
        if (loaded) _savedValues = jsonEncode(formValues);
      }
    } catch (e) {
      log(e.toString());
    } finally {
      if (!isClosed) {
        loadFailed = !loaded;
        isInitializing = false;
        update([GetBuilderIDs.editScreenInit, saveButtonId]);
      }
    }
  }

  /// Sends the form and closes the editor on success. A second call while one
  /// is running does nothing.
  Future<void> runSave(Future<ApiResponse<void>> Function() request) async {
    if (!canSave) return;
    if (!authService.canEditProfile) {
      showCustomSnackBar(title: LocalKeys.kSomethingWentWrong.tr);
      return;
    }
    isSaving = true;
    update([saveButtonId]);
    try {
      final result = await request();
      if (isClosed) return;
      if (result.success) closeRoute(true);
      showCustomSnackBar(
        title: result.message.isEmpty && !result.success
            ? LocalKeys.kSomethingWentWrong.tr
            : result.message,
        isError: !result.success,
      );
    } catch (e) {
      log(e.toString());
      showCustomSnackBar(title: ApiException.messageOf(e));
    } finally {
      isSaving = false;
      if (!isClosed) update([saveButtonId]);
    }
  }

  /// Returns false when declined, or when a question is already on screen.
  Future<bool> askToConfirm(String message, String confirmText) async {
    if (_isConfirming) return false;
    _isConfirming = true;
    try {
      return await confirm(message, confirmText);
    } finally {
      _isConfirming = false;
    }
  }

  /// Handles the back button. Leaving is blocked while a save is running.
  Future<void> requestLeave() async {
    if (isSaving) return;
    if (hasUnsavedChanges &&
        !await askToConfirm(
          LocalKeys.kDiscardChangesMessage.tr,
          LocalKeys.kDiscard.tr,
        )) {
      return;
    }
    closeRoute();
  }
}

/// Routes the app bar and system back buttons through [onLeave]. The iOS swipe
/// back gesture is disabled here, so it cannot skip the discard question.
class LeaveGuard extends StatelessWidget {
  final VoidCallback onLeave;
  final Widget child;
  const LeaveGuard({super.key, required this.onLeave, required this.child});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onLeave();
      },
      child: child,
    );
  }
}
