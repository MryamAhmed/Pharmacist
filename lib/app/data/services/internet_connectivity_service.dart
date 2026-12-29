import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/values/app_colors.dart';
import '../../core/values/app_text_style.dart';
import '../../core/values/localization/local_keys.dart';
import '../../core/widgets/dialogs/title_message_dialog.dart';

class InternetConnectivityService extends GetxService {
  final _connectivity = Connectivity();
  final RxBool isConnected = true.obs;
  bool _isDialogShowing = false;
  BuildContext? _dialogContext;

  @override
  void onInit() {
    super.onInit();

    _startConnectivityStream();
  }

  Future<void> _checkConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _updateConnectionStatus(result);
    } catch (e) {
      isConnected.value = false;
    }
  }

  void _startConnectivityStream() {
    _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      log(
        ">>>>>Internet Connectivity Changed: $result ===>>> Has Internet: ${isConnected.value}",
      );

      _updateConnectionStatus(result);
    });
  }

  void _updateConnectionStatus(ConnectivityResult result) {
    isConnected.value = result != ConnectivityResult.none;

    if (!isConnected.value && !_isDialogShowing) {
      showNoInternetDialog();
    } else if (isConnected.value && _isDialogShowing) {
      _closeNoInternetDialog();
    }
  }

  Future<bool> checkInternetConnectivity() async {
    await _checkConnectivity();
    return isConnected.value;
  }

  /// Removes the offline dialog only, never the screen or dialog around it.
  void _closeNoInternetDialog() {
    final context = _dialogContext;
    if (context != null && context.mounted) {
      final route = ModalRoute.of(context);
      if (route != null) Navigator.of(context).removeRoute(route);
    }
    _onDialogGone(context);
  }

  /// A removed route never completes `Get.dialog`, so the flag is reset here
  /// and from the dialog's dispose.
  void _onDialogGone(BuildContext? context) {
    if (!identical(context, _dialogContext)) return;
    _isDialogShowing = false;
    _dialogContext = null;
  }

  void showNoInternetDialog() {
    if (_isDialogShowing) return;
    _isDialogShowing = true;

    Get.dialog(
      _NoInternetDialog(
        onShown: (context) => _dialogContext = context,
        onGone: _onDialogGone,
        onRetry: _closeNoInternetDialog,
      ),
      barrierDismissible: false,
      useSafeArea: true,
      barrierColor: const Color.fromARGB(150, 0, 0, 0),
    );
  }
}

class _NoInternetDialog extends StatefulWidget {
  final ValueChanged<BuildContext> onShown;
  final ValueChanged<BuildContext> onGone;
  final VoidCallback onRetry;
  const _NoInternetDialog({
    required this.onShown,
    required this.onGone,
    required this.onRetry,
  });

  @override
  State<_NoInternetDialog> createState() => _NoInternetDialogState();
}

class _NoInternetDialogState extends State<_NoInternetDialog> {
  @override
  void initState() {
    super.initState();
    widget.onShown(context);
  }

  @override
  void dispose() {
    widget.onGone(context);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TitleMessageDialog(
      buttonTextStyle: AppTextStyles.englishLight16.copyWith(
        color: AppColors.whiteText,
      ),
      message: LocalKeys.kNoInternetConnection.tr,
      buttonText: LocalKeys.kTryAgain.tr,
      onButtonClick: widget.onRetry,
    );
  }
}
