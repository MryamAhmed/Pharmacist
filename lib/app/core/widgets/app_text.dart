import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import '../values/app_colors.dart';
import '../values/app_text_style.dart';
import '../values/localization/test_keys.dart';
import 'auto_direction.dart';

class AppText extends StatelessWidget {
  const AppText({
    Key? key,
    required this.text,
    this.style,
    this.textAlign,
    this.maxLines = 1,
    this.isUnderline = false,
    this.noMaxLinesLimit = false,
    this.overflow,
    this.minFontSize,
    this.dividerColor,
    this.textDirection,
    this.maxFontSize,
  }) : super(key: key);

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int maxLines;
  final bool isUnderline;
  final bool noMaxLinesLimit;
  final TextOverflow? overflow;
  final double? minFontSize;
  final double? maxFontSize;

  final Color? dividerColor;
  final TextDirection? textDirection;
  double _getTextWidth(String text, TextStyle style) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: textDirection ?? TextDirection.ltr,
    )..layout();
    return textPainter.size.width;
  }

  @override
  Widget build(BuildContext context) {
    final resolvedStyle = style ?? AppTextStyles.englishLight14;
    final textWidth = _getTextWidth(text, resolvedStyle);

    return AutoDirection(
      key: const Key(TestKeys.autoDirection),
      text: text,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AutoSizeText(
            text,
            style: resolvedStyle,
            maxLines: noMaxLinesLimit ? 100 : maxLines,
            minFontSize: minFontSize ?? 10,
            maxFontSize: maxFontSize ?? 100,
            textAlign: textAlign,
            textDirection: textDirection ?? Directionality.of(context),
            overflow: noMaxLinesLimit
                ? TextOverflow.visible
                : overflow ?? TextOverflow.ellipsis,
          ),
          if (isUnderline)
            Container(
              height: 1.5,
              width: textWidth,
              color: dividerColor ?? AppColors.blackText,
            ),
        ],
      ),
    );
  }
}
