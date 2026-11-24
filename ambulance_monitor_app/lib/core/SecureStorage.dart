import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage();

  static const _tokenKey = 'auth_token';
  static const _occurrenceKey = 'cached_occurrence';

  static Future<void> saveToken(String token) async {
    await _storage.write(
      key: _tokenKey,
      value: token,
    );
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  static Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  static Future<void> saveOccurrence(String occurrenceJson) async {
    await _storage.write(
      key: _occurrenceKey,
      value: occurrenceJson,
    );
  }

  static Future<String?> getCachedOccurrence() async {
    return await _storage.read(key: _occurrenceKey);
  }

  static Future<void> clearOccurrence() async {
    await _storage.delete(key: _occurrenceKey);
  }

  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}