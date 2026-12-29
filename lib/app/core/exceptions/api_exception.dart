import 'package:get/get.dart';

import '../values/localization/local_keys.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  /// Builds the exception from an error response body of any shape (JSON
  /// without `message`, an HTML error page, ...).
  factory ApiException.fromBody(dynamic body) {
    final message = body is Map ? body['message'] : null;
    if (message is String && message.trim().isNotEmpty) {
      return ApiException(message);
    }
    return ApiException(LocalKeys.kSomethingWentWrong.tr);
  }

  /// The text to show the user for any caught [error].
  static String messageOf(Object error) => error is ApiException
      ? error.message
      : LocalKeys.kSomethingWentWrong.tr;
}
