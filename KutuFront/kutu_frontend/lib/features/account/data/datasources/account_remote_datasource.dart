import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/account/data/models/user_model.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';

abstract class AccountRemoteDataSource {
  Future<UserModel> getUserInfo();
  Future<UserModel> updatePersonalInfo(int userId, Map<String, dynamic> data);
  Future<UserModel> updateEmail(int userId, String newEmail);
  Future<void> updatePassword(
    int userId,
    String oldPassword,
    String newPassword,
  );
  Future<void> deleteAccount();
  Future<PhotoUploadResponse> uploadUserPhoto(File file);
}

class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  final ApiClient _apiClient;

  AccountRemoteDataSourceImpl(this._apiClient);

  @override
  Future<UserModel> getUserInfo() async {
    final response = await _apiClient.get('/auth/user/me');
    return UserModel.fromJson(response.data);
  }

  @override
  Future<UserModel> updatePersonalInfo(
    int userId,
    Map<String, dynamic> data,
  ) async {
    data.removeWhere((key, value) => value == null);
    await _apiClient.put('/user/update-data/$userId', data: data);
    return getUserInfo();
  }

  @override
  Future<UserModel> updateEmail(int userId, String newEmail) async {
    await _apiClient.put(
      '/user/update-email/$userId',
      data: {'new_email': newEmail},
    );
    return getUserInfo();
  }

  @override
  Future<void> updatePassword(
    int userId,
    String oldPassword,
    String newPassword,
  ) async {
    await _apiClient.put(
      '/user/update-password/$userId',
      data: {'old_password': oldPassword, 'new_password': newPassword},
    );
  }

  @override
  Future<void> deleteAccount() async {
    await _apiClient.delete('/user/delete-me');
  }

  @override
  Future<PhotoUploadResponse> uploadUserPhoto(File file) async {
    String fileName = file.path.split('/').last;

    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(file.path, filename: fileName),
    });

    try {
      final response = await _apiClient.put('/user/save-photo', data: formData);

      if (response.data == null) throw Exception("Response data is null");

      final photoPath =
          response.data['avatar_path'] ?? response.data['file_path'];
      final analysisData = response.data['analysis'];

      if (photoPath == null) throw Exception("Avatar path is null");
      if (analysisData == null) throw Exception("Analysis data is null");

      Map<String, dynamic> analysisMap;
      if (analysisData is String) {
        analysisMap = jsonDecode(analysisData);
      } else {
        analysisMap = analysisData as Map<String, dynamic>;
      }

      return PhotoUploadResponse(
        avatarPath: photoPath.toString(),
        analysis: SkinAnalysisResult.fromJson(analysisMap),
      );
    } catch (e, stack) {
      print("❌ DATA SOURCE ERROR: $e");
      print(stack);
      rethrow;
    }
  }
}
