import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';

import '../../../flavors.dart';
import '../../core/values/app_constants.dart';
import '../services/auth_service.dart';
import '../services/internet_connectivity_service.dart';
import '../services/language_service.dart';
import '../services/secure_storage_service.dart';

class AppProvider extends GetConnect {
  final RxBool _isNoInternet = false.obs;
  final RxBool _retryForExpiredToken = false.obs;
  final RxBool isDialogOpen = false.obs;
  final RxBool _isUserUnauthorized = false.obs;
  InternetConnectivityService internetConnectivityService =
      Get.find<InternetConnectivityService>();
  final SecureStorageService secureStorageService =
      Get.find<SecureStorageService>();
  final languageService = Get.find<LanguageService>();

  @override
  Future<void> onInit() async {
    httpClient.maxAuthRetries = 1;
    httpClient.defaultContentType = AppConstants.applicationJson;
    httpClient.baseUrl = Flavor.baseUrl;
    httpClient.followRedirects = true;
    httpClient.timeout = const Duration(
      seconds: AppConstants.apiTimeoutSeconds,
    );
    httpClient.addRequestModifier<dynamic>(
      (request) async => await updateHeaders(request),
    );
    if (kDebugMode) {
      // Registered after updateHeaders so the logged headers are the final ones.
      httpClient.addRequestModifier<dynamic>(logRequest);
    }
    ever(_isNoInternet, networkStatusChanged);
    ever(_isUserUnauthorized, handleUnauthorizedUser);
  }

  void handleUnauthorizedUser(bool value) {
    if (value) {
      Get.find<AuthService>().logout();
    }
  }

  FutureOr<Request<dynamic>> updateHeaders(Request<dynamic> request) async {
    request.headers[AppConstants.acceptHeader] = AppConstants.applicationJson;
    request.headers[AppConstants.contentTypeHeader] =
        request.headers[AppConstants.contentTypeHeaderLowercase] ??
        AppConstants.applicationJson;
    request.headers[AppConstants.xRequestedWithHeader] =
        AppConstants.xmlHttpRequest;
    final String? accessToken = await secureStorageService
        .getJWTAccessTokenFromSecureStorage();

    if (accessToken != null && accessToken.trim().isNotEmpty) {
      request.headers[AppConstants.authorizationHeader] =
          "${AppConstants.bearerPrefix}$accessToken";
    }
    request.headers[AppConstants.languageHeader] =
        languageService.currentLanguage;
    return request;
  }

  /// Debug-only: logs method, url, headers and body of an outgoing request.
  /// The body stream can only be read once, so it is read here and replaced
  /// with a fresh stream holding the same bytes.
  Future<Request<dynamic>> logRequest(Request<dynamic> request) async {
    var outgoing = request;
    String body;
    final files = request.files;
    if (files != null) {
      body =
          'multipart/form-data -> fields: '
          '${files.fields.map((e) => '${e.key}=${e.value}').toList()}, '
          'files: ${files.files.map((e) => '${e.key}=${e.value.filename}').toList()}';
    } else {
      final bytes = await request.bodyBytes.toBytes();
      outgoing = request.copyWith(
        bodyBytes: bytes.toStream(),
        appendHeader: false,
      );
      body = bytes.isEmpty ? '<empty>' : _prettyJson(utf8.decode(bytes));
    }
    log(
      '===============API Request======================\n'
      '${request.method} ${request.url}\n'
      'Headers: ${_prettyJson(request.headers)}\n'
      'Body: $body',
    );
    return outgoing;
  }

  String _prettyJson(Object? data) {
    try {
      final decoded = data is String ? jsonDecode(data) : data;
      return const JsonEncoder.withIndent(
        '  ',
        _toEncodable,
      ).convert(decoded);
    } catch (_) {
      return data.toString();
    }
  }

  static Object? _toEncodable(Object? value) => value.toString();

  void networkStatusChanged(bool networkUnAvailable) {
    if (networkUnAvailable == true) {
      isDialogOpen.value = true;
      internetConnectivityService.showNoInternetDialog();
    } else {
      if (Get.isDialogOpen != null && Get.isDialogOpen! && isDialogOpen.value) {
        isDialogOpen.value = false;
        Get.back(); // Closes the Network Dialog
      }
    }
  }

  Future<Response<dynamic>?> handleNetworkError(
    Future<Response<dynamic>> response,
  ) async {
    Response<dynamic>? result;
    try {
      _isNoInternet.value = !(await internetConnectivityService
          .checkInternetConnectivity());
      result = await response;
      if (result.statusCode == 401 ||
          result.body == AppConstants.unauthorized) {
        if (kDebugMode) {
          log(
            "======================Unauthorized User==========================",
          );
        }
        _isUserUnauthorized.value = true;
      }
      if (kDebugMode) {
        log(
          "===============API Response======================\n"
          "${result.request?.method} ${result.request?.url}\n"
          "Request Headers: ${_prettyJson(result.request?.headers)}\n"
          "Status Code: ${result.statusCode}\n"
          "Response Headers: ${_prettyJson(result.headers)}\n"
          "Response Body: ${_prettyJson(result.body)}",
        );
      }
    } catch (e) {
      log(e.toString());
      if (e is SocketException || e is TimeoutException) {
        _isNoInternet.value = true;
      }

      rethrow;
    }
    return result;
  }

  Future<bool> shouldRetry() async {
    if (_isNoInternet.value || !_retryForExpiredToken.value) {
      return false;
    }
    await Future.delayed(
      const Duration(seconds: AppConstants.retryDelaySeconds),
    );
    return _isNoInternet.value || _retryForExpiredToken.value;
  }
}
