import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../gen/assets.gen.dart';
import '../utliz/directionality_utils.dart';
import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/app_values.dart';
import '../values/localization/test_keys.dart';
import 'app_text.dart';

class AppTextField extends StatefulWidget {
  final bool enableAutoFocus;
  final String? hintText;
  final String? labelText;
  final TextEditingController? controller;
  final bool isPassword;
  final bool readOnly;
  final bool isEnabled;
  final bool isOneWordOnly;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final void Function(String)? onSubmitted;
  final void Function()? onSuffixIconPressed;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double? suffixIconWidth;
  final double? suffixIconHeight;
  final EdgeInsetsGeometry? contentPadding;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final TextStyle? errorStyle;
  final bool autofocus;
  final FocusNode? focusNode;
  final double? prefixIconWidth;
  final double? prefixIconHeight;
  const AppTextField({
    super.key,
    this.enableAutoFocus = true,
    this.hintText,
    this.labelText,
    this.controller,
    this.isPassword = false,
    this.readOnly = false,
    this.isEnabled = true,
    this.isOneWordOnly = false,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.onTap,
    this.onSubmitted,
    this.onSuffixIconPressed,
    this.inputFormatters,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixIconWidth,
    this.suffixIconHeight,
    this.contentPadding,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
    this.hintStyle,
    this.textStyle,
    this.labelStyle,
    this.errorStyle,
    this.autofocus = false,
    this.focusNode,
    this.prefixIconWidth,
    this.prefixIconHeight,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscureText = false;
  String text = '';

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    widget.controller?.addListener(_keepCursorAtEnd);
  }

  @override
  void didUpdateWidget(AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_keepCursorAtEnd);
      widget.controller?.addListener(_keepCursorAtEnd);
    }
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_keepCursorAtEnd);
    super.dispose();
  }

  void _keepCursorAtEnd() {
    final controller = widget.controller;
    if (controller == null) return;
    if (controller.selection ==
        TextSelection.fromPosition(
          TextPosition(offset: controller.text.length - 1),
        )) {
      controller.selection = TextSelection.fromPosition(
        TextPosition(offset: controller.text.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<TextInputFormatter> formatters = [
      if (widget.isOneWordOnly) FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ...?widget.inputFormatters,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null) ...[
          AppText(
            text: widget.labelText!,
            style: AppTextStyles.englishSemiBold12,
          ),
          const Gap(4),
        ],
        TextFormField(
          key: const Key(TestKeys.autoDirection),
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          autofocus: widget.enableAutoFocus ? widget.autofocus : false,
          focusNode: widget.focusNode,
          controller: widget.controller,
          obscureText: widget.isPassword ? _obscureText : widget.obscureText,
          obscuringCharacter: '*',
          readOnly: widget.readOnly,
          enabled: widget.isEnabled,
          keyboardType: widget.keyboardType,
          textDirection: DirectionalityUtils.isRTL(context, text)
              ? TextDirection.rtl
              : TextDirection.ltr,
          validator: widget.validator,
          onChanged: (value) {
            setState(() {
              text = value;
            });
            widget.onChanged?.call(value);
          },
          onTap: widget.onTap,
          onFieldSubmitted: widget.onSubmitted,
          inputFormatters: formatters,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          textCapitalization: widget.textCapitalization,
          style:
              widget.textStyle ??
              AppTextStyles.englishLight14.copyWith(color: AppColors.blackText),

          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle:
                widget.hintStyle ??
                AppTextStyles.englishRegular12LabelBlackColor,

            errorStyle: widget.errorStyle,
            errorMaxLines: 3,

            fillColor: widget.fillColor ?? AppColors.whiteText,
            filled: true,
            contentPadding:
                widget.contentPadding ??
                const EdgeInsets.symmetric(
                  horizontal: AppPadding.p16,
                  vertical: AppPadding.p8,
                ),

            prefixIcon: widget.prefixIcon,
            prefixIconConstraints: BoxConstraints(
              minWidth: widget.prefixIconWidth ?? 24.w,
              minHeight: widget.prefixIconHeight ?? 24.h,
            ),

            suffixIcon: widget.isPassword
                ? IconButton(
                    icon:
                        (_obscureText
                                ? Assets.images.icons.eyeSlash
                                : Assets.images.icons.eye)
                            .svg(
                              width: widget.suffixIconWidth ?? 20.spMin,
                              height: widget.suffixIconHeight ?? 20.spMin,
                              colorFilter: const ColorFilter.mode(
                                AppColors.blackText,
                                BlendMode.srcIn,
                              ),
                            ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                      widget.onSuffixIconPressed?.call();
                    },
                  )
                : widget.suffixIcon != null
                ? GestureDetector(
                    onTap: widget.onSuffixIconPressed,
                    child: Container(
                      width: widget.suffixIconWidth ?? 24.w,
                      height: widget.suffixIconHeight ?? 24.h,
                      alignment: Alignment.center,
                      child: widget.suffixIcon,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
