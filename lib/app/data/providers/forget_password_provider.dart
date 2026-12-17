import 'package:get/get.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/api_parameters.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import 'app_provider.dart';

class ForgetPasswordProvider extends AppProvider {
  Future<ApiResponse<void>> forgotPassword({required String email}) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        post(
          EndpointConstants.kForgotPassword,
          null,
          query: {ApiParameters.email: email},
        ),
      );
    } while (await shouldRetry());
    if (result == null || result.body == null) {
      throw ApiException(LocalKeys.kSomethingWentWrong.tr);
    }
    if (!result.isOk) {
      final message = result.body["message"];
      throw ApiException(message);
    }

    return ApiResponse.fromJson(result.body, null);
  }

  Future<ApiResponse<void>> confirmOtp({
    required String email,
    required String otp,
  }) async {
    Response<dynamic>? result;
    do {
      final data = {ApiParameters.email: email, ApiParameters.otp: otp};
      result = await handleNetworkError(
        post(EndpointConstants.kConfirmOtp, null, query: data),
      );
    } while (await shouldRetry());

    if (result == null || result.body == null) {
      throw ApiException(LocalKeys.kSomethingWentWrong.tr);
    }
    if (!result.isOk) {
      final message = result.body["message"];
      throw ApiException(message);
    }

    return ApiResponse.fromJson(result.body, null);
  }

  Future<ApiResponse<void>> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    Response<dynamic>? result;
    do {
      final data = {
        ApiParameters.email: email,
        ApiParameters.newPassword: newPassword,
      };
      result = await handleNetworkError(
        post(EndpointConstants.kResetPassword, data),
      );
    } while (await shouldRetry());

    if (result == null || result.body == null) {
      throw ApiException(LocalKeys.kSomethingWentWrong.tr);
    }
    if (!result.isOk) {
      final message = result.body["message"];
      throw ApiException(message);
    }

    return ApiResponse.fromJson(result.body, null);
  }
}
