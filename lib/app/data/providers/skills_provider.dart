import 'package:get/get.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import '../models/skill_model.dart';
import 'app_provider.dart';

class SkillsProvider extends AppProvider {
  Future<ApiResponse<SkillsResponseModelList>> getSkills() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetSkills));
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
      (data) => SkillsResponseModelList.fromJson(data as List),
    );
  }

  Future<ApiResponse<SkillModel>> addSkill(SkillModel skill) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        post(EndpointConstants.kAddSkill, skill.toJson()),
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
      (data) => SkillModel.fromJson(data as Map<String, dynamic>),
    );
  }

  Future<ApiResponse<void>> updateSkills({
    required List<SkillModel> skillsList,
  }) async {
    final data = SkillModel.skillsListToJson(skillsList);
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        put(EndpointConstants.kUpdateSkills, data),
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
