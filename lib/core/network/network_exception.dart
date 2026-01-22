import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;

  NetworkException(this.message);

  factory NetworkException.fromDio(dynamic error) {
    if (error is DioException) {
      return NetworkException(
        error.response?.data['message'] ?? 'Network error',
      );
    }
    return NetworkException('Unexpected error');
  }
}
