import 'package:get/get.dart';
import 'package:job_finder/app/data/models/job_filter_request_model.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import '../models/jobs_list_model.dart';
import 'app_provider.dart';

class JobsProvider extends AppProvider {
  Future<ApiResponse<PharmacyJobsList>> getJobsList({
    JobFilterRequest? filter,
  }) async {
    Response<dynamic>? result;
    do {
      final body = filter?.toJson() ?? {};
      result = await handleNetworkError(post(EndpointConstants.kGetJobs, body));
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
      (data) => PharmacyJobsList.fromJson(data as List),
    );
  }

  Future<ApiResponse<PharmacyJobsList>> getSavedJobs() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetSavedJobs));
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
      (data) => PharmacyJobsList.fromJson(data as List),
    );
  }

  Future<ApiResponse<void>> saveJob({required String jobId}) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        post(EndpointConstants.kSaveJob(jobId), null),
      );
    } while (await shouldRetry());

    if (result == null || result.body == null) {
      throw ApiException(LocalKeys.kSomethingWentWrong.tr);
    }
    if (!result.isOk) {
      final message = result.body["message"];
      throw ApiException(message);
    }

    return ApiResponse.fromJson(result.body, (data) => null);
  }

  Future<ApiResponse<void>> removeSavedJob({required String jobId}) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        post(EndpointConstants.kRemoveSavedJob(jobId), null),
      );
    } while (await shouldRetry());

    if (result == null || result.body == null) {
      throw ApiException(LocalKeys.kSomethingWentWrong.tr);
    }
    if (!result.isOk) {
      final message = result.body["message"];
      throw ApiException(message);
    }

    return ApiResponse.fromJson(result.body, (data) => null);
  }
}
