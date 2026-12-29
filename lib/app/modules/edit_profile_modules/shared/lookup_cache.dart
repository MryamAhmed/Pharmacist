import 'package:get/get.dart';

import '../../../core/exceptions/api_exception.dart';
import '../../../core/values/localization/local_keys.dart';
import '../../../data/models/api_response_model.dart';
import '../../../data/models/lookup_response_model.dart';
import '../../../data/services/auth_service.dart';

/// Lookup lists rarely change, so they are kept between visits to the editors.
/// They are dropped when the user signs in again or the language changes.
class LookupCache {
  static final Map<String, LookupResponseModelList> _lists = {};
  static Object? _session;
  static String? _language;

  static void clear() => _lists.clear();

  /// Throws when the list could not be loaded.
  static Future<LookupResponseModelList> load(
    String name,
    AuthService authService,
    Future<ApiResponse<LookupResponseModelList>> Function() request,
  ) async {
    final session = authService.loginData;
    final language = Get.locale?.languageCode;
    if (!identical(session, _session) || language != _language) {
      clear();
      _session = session;
      _language = language;
    }
    final cached = _lists[name];
    if (cached != null) return cached;
    final result = await request();
    final data = result.data;
    if (data == null) {
      throw ApiException(
        result.message.isEmpty
            ? LocalKeys.kSomethingWentWrong.tr
            : result.message,
      );
    }
    return _lists[name] = data;
  }
}
