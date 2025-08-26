import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dio/dio.dart';
import 'api_client.dart';

class AuthService {
  final _storage = const FlutterSecureStorage();

  Future<bool> login(String email, String password) async {
    try {
      final dio = ApiClient().dio;
      final r = await dio.post('/auth/login', data: {'email': email, 'password': password});
      final token = r.data['token'] ?? r.data['access_token'];
      if (token != null) {
        await _storage.write(key: 'token', value: token.toString());
        return true;
      }
      return false;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async => await _storage.delete(key: 'token');
  Future<String?> token() async => await _storage.read(key: 'token');
}
