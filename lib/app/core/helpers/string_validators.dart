import 'package:get/get.dart';

import '../values/app_constants.dart';
import '../values/localization/local_keys.dart';

class StringValidators {
  static String get fieldEmpty => LocalKeys.kFieldCantBeEmpty.tr;
  static String get verificationCodeValidation =>
      LocalKeys.kCodeFieldCantBeEmpty.tr;

  static String? validateEmail(String? email) {
    email = email?.trim();
    final String? emptyValidation = validateEmpty(email);
    if (emptyValidation != null) return _emptyValidation(AppConstants.email);

    email = email!;

    const String exp = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

    if (!RegExp(exp).hasMatch(email)) {
      return _wrongStructure(AppConstants.email);
    }
    return null;
  }

  static String? validatePassword(String? password) {
    final String? emptyValidation = validateEmpty(password);
    if (emptyValidation != null) return _emptyValidation(AppConstants.password);
    if (password!.length < 8) {
      return LocalKeys.kPasswordMustBeAtLeast8Characters.tr;
    }
    password = password;

    const String exp = r'^(?!\s*$).+$';

    if (!RegExp(exp).hasMatch(password)) {
      return _wrongStructure(AppConstants.password);
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? password,
    String? confirmPassword,
  ) {
    final emptyValidation = validateEmpty(confirmPassword);
    if (emptyValidation != null) return _emptyValidation(AppConstants.password);
    if (password!.length < 8) {
      return LocalKeys.kPasswordMustBeAtLeast8Characters.tr;
    }
    if (confirmPassword != password) return LocalKeys.kNotMatchThePassword.tr;
    return null;
  }

  static String? validateMobile(String? mobile) {
    final String? emptyValidation = validateEmpty(mobile);
    if (emptyValidation != null) return emptyValidation;

    mobile = mobile!;

    const String exp = r'(^(?:[+0]9)?[0-9]{10,12}$)';

    if (!RegExp(exp).hasMatch(mobile)) {
      return _wrongStructure(AppConstants.mobile);
    }
    return null;
  }

  // Empty or null validation return fieldEmpty
  static String? validateEmpty(String? value) {
    if (value == null) return fieldEmpty;
    if (value.isEmpty) return fieldEmpty;
    return null;
  }

  static String? validate4FieldsEmpty(String? value) {
    if (value == null) return verificationCodeValidation;
    if (value.isEmpty) return verificationCodeValidation;
    if (value.length < 4) return verificationCodeValidation;
    return null;
  }

  static String _wrongStructure(String type) {
    switch (type.toLowerCase()) {
      case AppConstants.email:
        return LocalKeys.kInvalidEmailFormat.tr;
      case AppConstants.password:
        return LocalKeys.kInvalidPasswordFormat.tr;
      case AppConstants.mobile:
        return LocalKeys.kInvalidMobileFormat.tr;
      default:
        return LocalKeys.kSomethingWentWrong.tr;
    }
  }

  static String _emptyValidation(String type) {
    switch (type.toLowerCase()) {
      case AppConstants.email:
        return LocalKeys.kEmailFieldCantBeEmpty.tr;
      case AppConstants.password:
        return LocalKeys.kPasswordFieldCantBeEmpty.tr;
      default:
        return LocalKeys.kFieldCantBeEmpty.tr;
    }
  }
}
