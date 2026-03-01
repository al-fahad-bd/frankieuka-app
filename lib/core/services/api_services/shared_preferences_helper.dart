import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';

class SharedPreferencesHelper {
  static const String _accessTokenKey = 'token';
  static const String _refreshTokenKey = 'refreshtoken';
  static const String _fcmToken = 'fcmtoken';

  static final _box = GetStorage();

  static Future<void> init() async {
    debugPrint('⚙️ SharedPreferencesHelper (via GetStorage) ready');
  }

  // Save access token
  static Future<void> saveAccessToken(String token) async {
    await _box.write(_accessTokenKey, token);
  }

  // Retrieve access token
  static Future<String?> getAccessToken() async {
    return _box.read(_accessTokenKey);
  }

  // Save FCM token
  static Future<void> saveFCMToken(String token) async {
    await _box.write(_fcmToken, token);
  }

  // Retrieve FCM token
  static Future<String?> getFCMToken() async {
    return _box.read(_fcmToken);
  }

  // Save refreash token
  static Future<void> saveRefreshToken(String token) async {
    await _box.write(_refreshTokenKey, token);
  }

  // Retrieve refreash token
  static Future<String?> getRefreshToken() async {
    return _box.read(_refreshTokenKey);
  }

  // Clear access token
  static Future<void> clearAccessToken() async {
    await _box.remove(_accessTokenKey);
    await _box.remove(_refreshTokenKey);
  }

  // Logout user and clear all data
  static Future<void> logout() async {
    await _box.erase();
  }

  // --------------------------------------------------------------
  // TOKEN VALIDATION & DECODING
  // --------------------------------------------------------------

  static Future<String?> getValidToken() async {
    final token = await getAccessToken();
    if (token == null || token.isEmpty) return null;

    if (!isTokenValid(token)) {
      await clearAccessToken();
      return null;
    }

    return token;
  }

  static bool isTokenValid(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return false;

      final payload = json.decode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );

      final exp = payload['exp'] as int?;
      if (exp == null) return false;

      return exp > DateTime.now().millisecondsSinceEpoch ~/ 1000;
    } catch (_) {
      return false;
    }
  }

  static String? decodeTokenRole(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      final payload = json.decode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );

      // Extract role from token payload
      final role = payload['role'] as String?;
      debugPrint('🔐 Decoded Token Role: $role');
      return role;
    } catch (e) {
      debugPrint('❌ Error decoding token role: $e');
      return null;
    }
  }
}
