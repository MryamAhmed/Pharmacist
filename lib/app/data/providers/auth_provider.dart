import 'app_provider.dart';

class AuthProvider extends AppProvider {
  // Future<BaseResponse<AuthData, List<String>>> login(
  //     {required String email, required String password}) async {
  //   Response<dynamic>? result;
  //   do {
  //     final data = {
  //       ApiParameters.email: email,
  //       ApiParameters.password: password,
  //     };
  //     result = await handleNetworkError(
  //       post(
  //         EndpointConstants.kLogin,
  //         data,
  //       ),
  //     );
  //   } while (await shouldRetry());
  //   if (result == null || !result.isOk || result.body == null) {
  //     return BaseResponse.fromJson(
  //       result?.body,
  //       isSuccess: false,
  //       errorParser: (data) => List<String>.from(data as List<dynamic>),
  //     );
  //   }
  //
  //   return BaseResponse.fromJson(
  //     result.body,
  //     isSuccess: true,
  //     dataParser: AuthData.fromJson,
  //   );
  // }
}
