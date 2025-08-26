import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiClient {
  static const baseUrl = 'https://adamix.net/medioambiente/';
  final Dio dio;
  final _storage = const FlutterSecureStorage();

  ApiClient({bool withAuth = false})
      : dio = Dio(BaseOptions(baseUrl: baseUrl, connectTimeout: const Duration(seconds: 20))) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    if (withAuth) {
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) async {
        final token = await const FlutterSecureStorage().read(key: 'token');
        if (token != null) options.headers['Authorization'] = 'Bearer $token';
        handler.next(options);
      }));
    }
  }
}
