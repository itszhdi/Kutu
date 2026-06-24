import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/password_reset/data/models/temp_token_model.dart';
import 'package:kutu_frontend/features/password_reset/domain/entities/temp_token_entity.dart';
import 'package:kutu_frontend/features/password_reset/domain/repositories/password_reset_repository.dart';

class PasswordResetRepositoryImpl implements PasswordResetRepository {
  final ApiClient _apiClient;

  PasswordResetRepositoryImpl(this._apiClient);

  @override
  Future<void> requestPasswordReset(String email) async {
    try {
      await _apiClient.post('/auth/password/forgot', data: {'email': email});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<TempTokenEntity> verifyResetCode(String email, String code) async {
    try {
      final response = await _apiClient.post(
        '/auth/password/verify-code',
        data: {'email': email, 'reset_code': code},
      );

      final model = TempTokenModel.fromJson(response.data);
      return model.toEntity();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> resetPassword(
    String tempToken,
    String newPassword,
    String confirmPassword,
  ) async {
    try {
      await _apiClient.post(
        '/auth/password/reset',
        data: {
          'temp_token': tempToken,
          'new_password': newPassword,
          'confirm_password': confirmPassword,
        },
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
    if (e.response != null) {
      final data = e.response!.data;
      if (data is Map && data.containsKey('detail')) {
        return data['detail'].toString();
      }
      return 'Ошибка сервера: ${e.response!.statusCode}';
    }

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Превышено время ожидания';
    }

    if (e.type == DioExceptionType.connectionError) {
      return 'Ошибка подключения к серверу';
    }

    return 'Неизвестная ошибка';
  }
}
