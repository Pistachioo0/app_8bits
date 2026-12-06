import 'package:dio/dio.dart';

class DioClient {
  // Base URL FreeToGame API
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://www.freetogame.com/api',
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await _dio.get(path, queryParameters: queryParameters);
  }
}
