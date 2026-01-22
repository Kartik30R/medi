import 'dart:io';
import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/utils/app_constants.dart';

class CloudinaryService {
  final Dio _dio = DioClient.instance;

  Future<String> uploadFile(File file) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path),
      'upload_preset': AppConstants.uploadPreset,
    });

    final response = await _dio.post(
      'https://api.cloudinary.com/v1_1/${AppConstants.cloudName}/auto/upload',
      data: formData,
    );

    return response.data['secure_url'];
  }

  Future<String> uploadFromLink(String link) async {
    final response = await _dio.post(
      'https://api.cloudinary.com/v1_1/${AppConstants.cloudName}/auto/upload',
      data: {
        'file': link,
        'upload_preset': AppConstants.uploadPreset,
      },
    );

    return response.data['secure_url'];
  }
}
