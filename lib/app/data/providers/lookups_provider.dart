import 'package:get/get.dart';
import 'package:job_finder/app/data/models/api_response_model.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/lookup_response_model.dart';
import 'app_provider.dart';

class LookupsProvider extends AppProvider {
  Future<ApiResponse<LookupResponseModelList>> getJobStatus() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetJobStatuses));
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

  Future<ApiResponse<LookupResponseModelList>> getCategories() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetCategories));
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

  Future<ApiResponse<LookupResponseModelList>> getSubCategories() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetSubCategories),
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

  Future<ApiResponse<LookupResponseModelList>> getJobTypes() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetJobTypes));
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

  Future<ApiResponse<LookupResponseModelList>> getPositionLevels() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetPositionLevels),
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

  Future<ApiResponse<LookupResponseModelList>> getWorkplaceTypes() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetWorkplaceTypes),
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
}
