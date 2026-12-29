import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../gen/assets.gen.dart';
import '../../values/app_colors.dart';
import '../../values/app_text_style.dart';
import '../../values/app_values.dart';
import '../app_text.dart';

class SuccessDialog extends StatefulWidget {
  final VoidCallback? callAfter2Seconds;
  final String title;
  final String? message;
  final Widget? gapBetweenTitleAndMessage;
  final TextStyle? messageStyle;
  final String? imagePath;
  const SuccessDialog({
    Key? key,
    this.callAfter2Seconds,
    required this.title,
    this.message,
    this.gapBetweenTitleAndMessage,
    this.messageStyle,
    this.imagePath,
  }) : super(key: key);

  @override
  State<SuccessDialog> createState() => _SuccessDialogState();
}

class _SuccessDialogState extends State<SuccessDialog> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Started once, not on every rebuild.
    _timer = Timer(const Duration(seconds: 2), _close);
  }

  @override
  void dispose() {
    // Dismissed by the user: there is nothing left to close.
    _timer?.cancel();
    super.dispose();
  }

  /// Pops this dialog only. `Get.back()` would close an open snackbar instead.
  void _close() {
    final route = ModalRoute.of(context);
    if (route == null || !route.isActive) return;
    final navigator = Navigator.of(context);
    route.isCurrent ? navigator.pop() : navigator.removeRoute(route);
    widget.callAfter2Seconds?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.whiteText,
          borderRadius: BorderRadius.circular(24.r),
        ),
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              widget.imagePath ?? Assets.images.icons.success.path,
            ),
            const Gap(16),
            AppText(
              key: Key(widget.title),
              text: widget.title,
              style: AppTextStyles.englishBold16,
              textAlign: TextAlign.center,
            ),
            widget.gapBetweenTitleAndMessage ?? const Gap(4),
            if (widget.message != null)
              AppText(
                key: Key(widget.message!),
                textAlign: TextAlign.center,
                text: widget.message!,
                style: widget.messageStyle ?? AppTextStyles.englishRegular12,
                maxLines: 3,
              ),
          ],
        ),
      ),
    );
  }
}
