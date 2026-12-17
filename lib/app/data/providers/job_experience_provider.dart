import 'dart:developer';

import 'package:get/get.dart';
import 'package:job_finder/app/data/models/experience_request_model.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import 'app_provider.dart';

class JobExperienceProvider extends AppProvider {
  Future<ApiResponse<void>> updateJobExperience({
    required List<ExperienceRequestModel> experiencesList,
  }) async {
    final data = ExperienceRequestModel.workExperienceListToJson(
      experiencesList,
    );
    log(data.toString());
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        put(EndpointConstants.kUpdateJobExperience, data),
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
