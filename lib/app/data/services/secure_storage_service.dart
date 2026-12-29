import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/values/secure_storage_constant.dart';

class SecureStorageService extends GetxService {
  final _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );
  @override
  void onInit() {
    super.onInit();
    checkIfFirstRunToDeleteAllCachedData();
  }

  Future<String?> readFromStorage(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (err) {
      log(err.toString());
      return null;
    }
  }

  Future writeToStorage(String key, String? value) async {
    await _storage.write(key: key, value: value);
  }

  Future<void> deleteFromStorage(String key) async {
    return await _storage.delete(key: key);
  }

  Future<String> checkIfFirst() async {
    final value = await _storage.read(key: SecureStorageConstant.firstTime);

    if (value == null) {
      // first run
      await _storage.write(
        key: SecureStorageConstant.firstTime,
        value: SecureStorageConstant.falseValue,
      );
      return SecureStorageConstant.trueValue;
    }

    return value;
  }

  Future<void> checkIfFirstRunToDeleteAllCachedData() async {
    final prefs = await SharedPreferences.getInstance();

    if (prefs.getBool(SecureStorageConstant.firstRun) ?? true) {
      await _storage.deleteAll();
      prefs.setBool(SecureStorageConstant.firstRun, false);
    }
  }

  Future<void> changeFirstTimeUser() async {
    await _storage.write(
      key: SecureStorageConstant.firstTime,
      value: SecureStorageConstant.falseValue,
    );
  }

  /// The token of a session that must end when the app is closed.
  String? _sessionToken;

  /// With [persist] false ("Remember me" unchecked) the token is only kept in
  /// memory, so the next app start asks to sign in again.
  Future<void> setJWTAccessTokenToSecureStorage({
    required String? jwtAccessToken,
    bool persist = true,
  }) async {
    if (!persist) {
      await deleteJWTAccessTokenFromSecureStorage();
      _sessionToken = jwtAccessToken;
      return;
    }
    _sessionToken = null;
    await _storage.write(
      key: SecureStorageConstant.kJWTAccessToken,
      value: jwtAccessToken,
    );
  }

  Future<String?> getJWTAccessTokenFromSecureStorage() async {
    if (_sessionToken != null) return _sessionToken;
    return _storage.read(key: SecureStorageConstant.kJWTAccessToken);
  }

  Future deleteJWTAccessTokenFromSecureStorage() async {
    _sessionToken = null;
    return await _storage.delete(key: SecureStorageConstant.kJWTAccessToken);
  }
}
