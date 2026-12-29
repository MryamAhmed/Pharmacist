import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder/app/core/helpers/string_validators.dart';
import 'package:job_finder/app/core/values/app_constants.dart';
import 'package:job_finder/app/data/providers/app_provider.dart';

void main() {
  test('phone numbers with any country code are accepted', () {
    for (final phone in [
      '01001234567',
      '+201001234567',
      '+966501234567',
      '+14155550123',
    ]) {
      expect(StringValidators.validateMobile(phone), isNull, reason: phone);
    }
    for (final phone in ['', '12345', '+0100123456', '0100-123-4567', '+']) {
      expect(StringValidators.validateMobile(phone), isNotNull, reason: phone);
    }
  });

  test('blank text counts as empty', () {
    expect(StringValidators.validateEmpty('   '), isNotNull);
    expect(StringValidators.validateEmpty(' a '), isNull);
  });

  test('an email with surrounding spaces is valid', () {
    expect(StringValidators.validateEmail('  user@example.com '), isNull);
  });

  test('the field hints are values the fields accept', () {
    expect(
      StringValidators.validateIdNumber(AppConstants.idNumberHint),
      isNull,
    );
    expect(int.tryParse(AppConstants.experienceHint), isNotNull);
    expect(AppConstants.experienceHint, isNot(contains('+')));
  });

  test('passwords, tokens and codes are masked in logs', () {
    expect(
      AppProvider.redact({
        'email': 'a@b.com',
        'newPassword': 'secret',
        'data': {'token': 'jwt'},
        'list': [
          {'Authorization': 'Bearer jwt'},
        ],
      }),
      {
        'email': 'a@b.com',
        'newPassword': '***',
        'data': {'token': '***'},
        'list': [
          {'Authorization': '***'},
        ],
      },
    );
    final url = AppProvider.redactUrl(
      Uri.parse('https://x.test/confirm?email=a%40b.com&otp=123456'),
    );
    expect(url, isNot(contains('123456')));
    expect(url, contains('email='));
  });
}
