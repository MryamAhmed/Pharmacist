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
  }

  void handleUnauthorizedUser() => Get.find<AuthService>().logout();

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
      final fields = redact(Map.fromEntries(files.fields));
      body =
          'multipart/form-data -> fields: $fields, '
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
      '${request.method} ${redactUrl(request.url)}\n'
      'Headers: ${_prettyJson(request.headers)}\n'
      'Body: $body',
    );
    return outgoing;
  }

  String _prettyJson(Object? data) {
    try {
      final decoded = redact(data is String ? jsonDecode(data) : data);
      return const JsonEncoder.withIndent(
        '  ',
        _toEncodable,
      ).convert(decoded);
    } catch (_) {
      return data.toString();
    }
  }

  static const String _redacted = '***';
  static final RegExp _secretKey = RegExp(
    'password|token|authorization|otp',
    caseSensitive: false,
  );

  /// A copy of [data] with passwords, tokens and codes masked, for the logs.
  static Object? redact(Object? data) {
    if (data is Map) {
      return {
        for (final entry in data.entries)
          entry.key.toString(): _secretKey.hasMatch(entry.key.toString())
              ? _redacted
              : redact(entry.value),
      };
    }
    if (data is List) return data.map(redact).toList();
    return data;
  }

  static String redactUrl(Uri? url) {
    if (url == null || !url.hasQuery) return url.toString();
    final query = redact(url.queryParameters) as Map<String, Object?>;
    return url.replace(queryParameters: query).toString();
  }

  static Object? _toEncodable(Object? value) => value.toString();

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
        handleUnauthorizedUser();
      }
      if (kDebugMode) {
        log(
          "===============API Response======================\n"
          "${result.request?.method} ${redactUrl(result.request?.url)}\n"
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
