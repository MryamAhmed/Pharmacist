import 'package:get/get.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import '../models/education_request_model.dart';
import '../models/lookup_response_model.dart';
import 'app_provider.dart';

class EducationProvider extends AppProvider {
  Future<ApiResponse<LookupResponseModelList>> getUniversities() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetUniversities),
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
      (data) => LookupResponseModelList.fromJson(data as List),
    );
  }

  Future<ApiResponse<LookupResponseModelList>> getFaculties(
    int universityId,
  ) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetFaculties(universityId)),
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
      (data) => LookupResponseModelList.fromJson(data as List),
    );
  }

  Future<ApiResponse<LookupResponseModelList>> getDegrees() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetDegrees));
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
      (data) => LookupResponseModelList.fromJson(data as List),
    );
  }

  Future<ApiResponse<LookupResponseModelList>> getGraduationLevels() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetGraduateLevels),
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
      (data) => LookupResponseModelList.fromJson(data as List),
    );
  }

  Future<ApiResponse<void>> updateEducationDetails({
    required EducationRequestModel educationModel,
  }) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        put(EndpointConstants.kUpdateEducationDetails, educationModel.toJson()),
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
