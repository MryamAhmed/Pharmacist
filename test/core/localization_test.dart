import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder/app/core/values/localization/app_translations.dart';

/// A key without a translation shows up on screen as the raw key.
void main() {
  test('every LocalKeys constant used in lib has an English entry', () {
    const keysPath = 'lib/app/core/values/localization/local_keys.dart';
    final values = {
      for (final m in RegExp(
        r'''const\s+(?:String\s+)?(k\w+)\s*=\s*["']([^"']*)["']''',
      ).allMatches(File(keysPath).readAsStringSync()))
        m[1]!: m[2]!,
    };
    expect(values, isNotEmpty);

    final used = <String>{};
    for (final file in Directory('lib').listSync(recursive: true)) {
      final path = file.path.replaceAll('\\', '/');
      if (file is! File ||
          !path.endsWith('.dart') ||
          path.contains('/localization/langs/') ||
          path == keysPath) {
        continue;
      }
      for (final m in RegExp(
        r'LocalKeys\s*\.\s*(k\w+)',
      ).allMatches(file.readAsStringSync())) {
        used.add(m[1]!);
      }
    }

    final en = AppTranslations().keys['en']!;
    final missing = used
        .where((name) => !en.containsKey(values[name]))
        .toList();
    expect(missing, isEmpty);
  });
}
