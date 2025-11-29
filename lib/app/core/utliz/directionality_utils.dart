import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class DirectionalityUtils {
  static bool isRTL(BuildContext context, String value) {
    if (value.isEmpty) {
      return Directionality.of(context) == TextDirection.rtl;
    }
    return intl.Bidi.detectRtlDirectionality(value);
  }
}
