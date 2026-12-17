import 'package:get/get.dart';
import 'package:job_finder/app/core/values/localization/api_parameters.dart';
import 'package:job_finder/app/data/models/job_details_response_model.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import 'app_provider.dart';

class JobDetailsProvider extends AppProvider {
  Future<ApiResponse<JobDetailsResponseModel>> getJobDetails({
    required String id,
  }) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetJobDetails(id)),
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
      (data) => JobDetailsResponseModel.fromJson(data),
    );
  }

  Future<ApiResponse<void>> applyForJob({
    required String jobId,
    String? notes,
  }) async {
    Response<dynamic>? result;
    do {
      final body = {ApiParameters.jobId: jobId, ApiParameters.notes: notes};
      result = await handleNetworkError(
        post(EndpointConstants.kApplyForJob, body),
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
