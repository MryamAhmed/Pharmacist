import 'package:get/get.dart';
import 'package:job_finder/app/data/models/certificate_model.dart';

import '../../core/exceptions/api_exception.dart';
import '../../core/values/endpoint_constants.dart';
import '../../core/values/localization/local_keys.dart';
import '../models/api_response_model.dart';
import '../models/doctor_request_model.dart';
import '../models/lookup_response_model.dart';
import 'app_provider.dart';

class ProfileProvider extends AppProvider {
  Future<ApiResponse<LookupResponseModelList>> getCities() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(get(EndpointConstants.kGetCities));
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

  Future<ApiResponse<LookupResponseModelList>> getAreas(int cityId) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetAreas(cityId)),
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

  Future<ApiResponse<LookupResponseModelList>> getNationalities() async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        get(EndpointConstants.kGetNationalities),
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

  Future<ApiResponse<void>> updateDoctorDetails({
    required DoctorRequestModel doctorRequestModel,
  }) async {
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        put(
          EndpointConstants.kUpdateProfileDetails,
          doctorRequestModel.toJson(),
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

  Future<ApiResponse<void>> updateCertificates({
    required List<CertificateModel> certificatesList,
  }) async {
    final data = CertificateModel.certificateListToJson(certificatesList);
    Response<dynamic>? result;
    do {
      result = await handleNetworkError(
        put(EndpointConstants.kUpdateCertificates, data),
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
