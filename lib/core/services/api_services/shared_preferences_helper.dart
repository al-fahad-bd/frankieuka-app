import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';

class SharedPreferencesHelper {
  static const String _accessTokenKey = 'token';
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

  // Clear access token
  static Future<void> clearAccessToken() async {
    await _box.remove(_accessTokenKey);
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
    if (token.isEmpty) return false;
    try {
      final parts = token.split('.');
      // If it's an opaque token or not a standard 3-part JWT, assume valid if present
      if (parts.length != 3) return true;

      final normalizedPayload = base64Url.normalize(parts[1]);
      final payload = json.decode(
        utf8.decode(base64Url.decode(normalizedPayload)),
      );

      final exp = payload['exp'] as int?;
      // If exp is not included in JWT, assume token doesn't expire client-side
      if (exp == null) return true;

      return exp > (DateTime.now().millisecondsSinceEpoch ~/ 1000);
    } catch (_) {
      // If token decoding fails but token string exists, keep it active to avoid sudden logout
      return true;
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
