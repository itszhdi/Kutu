import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/account/data/models/like_status_model.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';

abstract class FavoritesRemoteDataSource {
  Future<List<ProductModel>> getUserLikes(int userId);
  Future<LikeStatusModel> toggleLike(int userId, int cosmeticId);
}

class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final ApiClient apiClient;

  FavoritesRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<ProductModel>> getUserLikes(int userId) async {
    try {
      final response = await apiClient.get('/like/likes/$userId');

      if (response.data == null || response.data['products'] == null) {
        return [];
      }

      final List<dynamic> data = response.data['products'];
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException('Ошибка обработки данных: $e');
    }
  }

  @override
  Future<LikeStatusModel> toggleLike(int userId, int cosmeticId) async {
    try {
      final response = await apiClient.post(
        '/like/likes/toggle/$userId/$cosmeticId',
      );
      return LikeStatusModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException('Ошибка при изменении лайка: $e');
    }
  }

  String _handleError(DioException e) {
    final data = e.response?.data;

    if (data != null) {
      if (data['detail'] != null) {
        if (data['detail'] is String) {
          return data['detail'];
        } else if (data['detail'] is List &&
            (data['detail'] as List).isNotEmpty) {
          return data['detail'][0]['msg'] ?? 'Ошибка валидации';
        }
      }
      if (data['message'] != null) {
        return data['message'].toString();
      }
    }

    return 'Ошибка! ${e.response?.statusCode ?? "Неизвестная ошибка"}';
  }
}
