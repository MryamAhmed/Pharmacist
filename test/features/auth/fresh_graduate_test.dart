/// QA-61: the experience step tells fresh graduates they can skip it.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder/app/core/values/localization/local_keys.dart';
import 'package:job_finder/app/core/values/localization/langs/ar.dart';
import 'package:job_finder/app/core/values/localization/langs/en.dart';
import 'dart:io';

void main() {
  test('the hint and skip button are on the experience step', () {
    final source = File(
      'lib/app/modules/complete_user_date/views/widgets/'
      'experience_details_widget.dart',
    ).readAsStringSync();
    expect(source, contains('TestKeys.freshGraduateSkip'));
    expect(source, contains('CompleteUserDateController>().skip()'));
    for (final map in [en, ar]) {
      expect(map[LocalKeys.kFreshGraduateHint], isNotEmpty);
      expect(map[LocalKeys.kFreshGraduateSkip], isNotEmpty);
    }
  });
}
