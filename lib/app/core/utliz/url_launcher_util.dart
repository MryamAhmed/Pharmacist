import 'dart:developer';

import 'package:url_launcher/url_launcher.dart';

class AppUrlLauncher {
  static Future<bool> openWhatsapp(String? rawLink) async {
    if (rawLink == null || rawLink.trim().isEmpty) {
      return false;
    }

    Uri? uri;
    final String trimmed = rawLink.trim();
    try {
      if (trimmed.startsWith('http://') ||
          trimmed.startsWith('https://') ||
          trimmed.startsWith('whatsapp://') ||
          trimmed.contains('wa.me') ||
          trimmed.contains('whatsapp.com')) {
        final String withScheme =
            (trimmed.startsWith('http') || trimmed.startsWith('whatsapp://'))
                ? trimmed
                : 'https://$trimmed';
        uri = Uri.parse(withScheme);
      } else {
        final String phone = trimmed.replaceAll(RegExp(r'[^0-9+]'), '');
        final String normalized =
            phone.startsWith('+') ? phone.substring(1) : phone;
        uri = Uri.parse('https://wa.me/$normalized');
      }

      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        return false;
      }
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    }
  }
}
