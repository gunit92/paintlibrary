import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenProvider {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }
  Future<String?> getUserId() async {
    return await _storage.read(key: 'user_id');
  }

  Future<void> setToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  Future<void> setUserId(String id) async {
    await _storage.write(key: 'user_id', value: id);
  }

  Future<void> removeToken() async {
    await _storage.delete(key: 'auth_token');
  }

  Future<void> removeUserId() async {
    await _storage.delete(key: 'user_id');
  }
}
