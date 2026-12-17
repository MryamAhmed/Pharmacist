import 'package:get/get.dart';
import 'package:job_finder/app/core/exceptions/api_exception.dart';
import 'package:job_finder/app/data/models/login_data_model.dart';

import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/api_parameters.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import '../models/profile_model.dart';
import '../models/register_data_model.dart';
import 'app_provider.dart';

class AuthProvider extends AppProvider {
  Future<ApiResponse<LoginData>> login({
    required String email,
    required String password,
  }) async {
    Response<dynamic>? result;
    do {
      final data = {
        ApiParameters.email: email,
        ApiParameters.password: password,
      };
      result = await handleNetworkError(post(EndpointConstants.kLogin, data));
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
      (data) => LoginData.fromJson(data as Map<String, dynamic>),
    );
  }

  Future<ApiResponse<LoginData>> register({
    required RegisterDataModel registerData,
  }) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        post(EndpointConstants.kRegister, registerData.toJson()),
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
      (data) => LoginData.fromJson(data as Map<String, dynamic>),
    );
  }

  Future<ApiResponse<ProfileModel>> getUserData() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetProfile));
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
      (data) => ProfileModel.fromJson(data as Map<String, dynamic>),
    );
  }

  Future<ApiResponse<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    Response<dynamic>? result;
    do {
      final body = {
        ApiParameters.currentPassword: currentPassword,
        ApiParameters.newPassword: newPassword,
      };
      result = await handleNetworkError(
        post(EndpointConstants.kChangePassword, body),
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
