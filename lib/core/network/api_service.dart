import 'package:dio/dio.dart';
import 'package:medi/core/network/dio_client.dart';
import 'package:medi/core/network/network_exception.dart';

class ApiService {
  final Dio _dio = DioClient.instance;

  Future<Response> get(String path,
      {Map<String, dynamic>? query}) async {
    try {
      return await _dio.get(path, queryParameters: query);
    } catch (e) {
      throw NetworkException.fromDio(e);
    }
  }

  Future<Response> post(String path,
      {dynamic data, Map<String, dynamic>? query}) async {
    try {
      return await _dio.post(path, data: data, queryParameters: query);
    } catch (e) {
      throw NetworkException.fromDio(e);
    }
  }

  Future<Response> upload(
      String path, FormData formData) async {
    try {
      return await _dio.post(path, data: formData);
    } catch (e) {
      throw NetworkException.fromDio(e);
    }
  }
}
