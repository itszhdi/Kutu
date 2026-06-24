import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/recommendations/data/models/recommendation_step_model.dart';

abstract class RecommendationRemoteDataSource {
  Future<List<RecommendationStepModel>> getRecommendations({
    String? brandCountry,
    String? sortBy,
  });
  Future<void> generateRecommendations();
  Future<List<String>> getRecommendationCountries();
}

class RecommendationRemoteDataSourceImpl
    implements RecommendationRemoteDataSource {
  final ApiClient _apiClient;

  RecommendationRemoteDataSourceImpl(this._apiClient);

  @override
  Future<List<RecommendationStepModel>> getRecommendations({
    String? brandCountry,
    String? sortBy,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (brandCountry != null) queryParams['brand_country'] = brandCountry;
      if (sortBy != null) queryParams['sort_by'] = sortBy;
      final response = await _apiClient.get(
        '/recs/get-recommended-cosmetics',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );
      final List data = response.data;
      return data
          .map((item) => RecommendationStepModel.fromJson(item))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<String>> getRecommendationCountries() async {
    try {
      final response = await _apiClient.get('/recs/recommendation-countries');
      final List raw = response.data['countries'] ?? [];
      return raw.map((e) => e.toString()).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> generateRecommendations() async {
    try {
      await _apiClient.post('/recs/save-recommendations');
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  String _handleError(DioException e) {
    final data = e.response?.data;
    if (data != null && data['detail'] != null) {
      return data['detail'].toString();
    }
    return 'Ошибка сервера при работе с рекомендациями';
  }
}
