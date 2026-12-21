import 'package:get/get.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import '../models/notification.dart';
import 'app_provider.dart';

class NotificationsProvider extends AppProvider {
  Future<ApiResponse<NotificationsList>> getNotifications() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetNotifications),
      );
    } while (await shouldRetry());

    if (result == null || result.body == null) {
      throw ApiException(LocalKeys.kSomethingWentWrong.tr);
    }
    if (!result.isOk) {
      final message = result.body["message"];
      throw ApiException(message);
    }
    return ApiResponse.fromJson(
      result.body,
      (data) => NotificationsList.fromJson(data as List),
    );
  }
}
