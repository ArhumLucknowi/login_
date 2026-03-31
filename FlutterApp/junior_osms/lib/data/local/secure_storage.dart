import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../core/constants/app_constants.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage();

  static Future<void> saveToken(String token) async {
    await _storage.write(key: AppConstants.tokenKey, value: token);
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.tokenKey);
  }

  static Future<void> saveUserInfo(Map<String, String> data) async {
    for (var e in data.entries) {
      await _storage.write(key: e.key, value: e.value);
    }
  }

  static Future<Map<String, String>> getUserInfo() async {
    return await _storage.readAll();
  }

  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}