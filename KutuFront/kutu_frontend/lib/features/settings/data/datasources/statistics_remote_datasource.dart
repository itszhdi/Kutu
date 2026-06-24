import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/settings/data/models/statistics_model.dart';

abstract class StatisticsRemoteDataSource {
  Future<FullStatisticsModel> getFullStatistics();
}

class StatisticsRemoteDataSourceImpl implements StatisticsRemoteDataSource {
  final ApiClient _apiClient;

  const StatisticsRemoteDataSourceImpl({required ApiClient apiClient})
    : _apiClient = apiClient;

  @override
  Future<FullStatisticsModel> getFullStatistics() async {
    try {
      final response = await _apiClient.get('/statistics/full');

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return FullStatisticsModel.fromJson(data);
      } else {
        throw ServerException('Ошибка сервера: ${response.statusCode}');
      }
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['detail'] ?? e.message;
      throw ServerException('Ошибка при загрузке статистики: $errorMessage');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
