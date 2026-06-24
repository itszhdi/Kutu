import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/network/api_client.dart';

class HelpRemoteDataSource {
  final ApiClient _apiClient;

  HelpRemoteDataSource(this._apiClient);

  Future<void> sendSupportMessage({
    required String category,
    required String message,
  }) async {
    try {
      await _apiClient.post(
        '/app/contact',
        data: {'category': category, 'message': message},
      );
    } on DioException catch (e) {
      throw Exception(e.message ?? 'Failed to send message');
    }
  }
}
