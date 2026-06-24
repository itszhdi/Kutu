import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/analyse/data/models/analyse_history_model.dart';
import 'package:kutu_frontend/features/product/data/datasources/cosmetic_remote_data_source.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';

abstract class AnalyseRemoteDataSource {
  Future<void> saveBirthDate(DateTime birthDate);
  Future<void> saveSex(String sex);
  Future<void> saveSkinType(List<String>? skinTypes);
  Future<void> saveSkinDetails(String? allergies, String? comment);
  Future<List<SkinTypeModel>> getSkinTypes(String lang);
  Future<List<AnalyseHistoryModel>> getAnalyseHistory();
  Future<void> submitSkinRating(int rating);
}

class AnalyseRemoteDataSourceImpl implements AnalyseRemoteDataSource {
  final ApiClient apiClient;
  final CosmeticRemoteDataSource cosmeticDataSource;

  AnalyseRemoteDataSourceImpl(this.apiClient, this.cosmeticDataSource);

  @override
  Future<void> saveBirthDate(DateTime birthDate) async {
    final dateStr =
        "${birthDate.year}-${birthDate.month.toString().padLeft(2, '0')}-${birthDate.day.toString().padLeft(2, '0')}";

    try {
      await apiClient.put(
        '/user/save-birth-date',
        data: {'birth_date': dateStr},
      );
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    }
  }

  String _handleError(DioException e) {
    final data = e.response?.data;
    if (data != null && data['detail'] != null) {
      final detail = data['detail'];
      if (detail is String) {
        return detail;
      } else if (detail is List) {
        try {
          return detail[0]['msg'] ?? 'Ошибка валидации данных';
        } catch (_) {
          return 'Ошибка валидации';
        }
      }
    }
    return 'Ошибка при сохранении данных';
  }

  @override
  Future<void> saveSex(String sex) async {
    try {
      await apiClient.put('/user/save-sex', data: {'user_sex': sex});
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['detail'] ?? 'Ошибка при сохранении пола',
      );
    }
  }

  @override
  Future<List<AnalyseHistoryModel>> getAnalyseHistory() async {
    try {
      final response = await apiClient.get('/analyse/history');
      final rawList = response.data['analyses'] as List;

      // Collect unique cosmetic IDs across all care items
      final cosmeticIds = <int>{};
      for (final item in rawList) {
        for (final care in (item['care'] as List? ?? [])) {
          final id =
              (care['cosmetic'] as Map<String, dynamic>?)?['cosmetic_id'];
          if (id != null) cosmeticIds.add(id as int);
        }
      }

      // Fetch all products in parallel by ID
      final products = await Future.wait(
        cosmeticIds.map((id) => cosmeticDataSource.getProductById(id)),
      );
      final productMap = <int, Product>{
        for (final p in products) p.cosmeticId: p,
      };

      return rawList
          .map(
            (e) => AnalyseHistoryModel.fromJson(
              e as Map<String, dynamic>,
              productMap,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    }
  }

  @override
  Future<void> saveSkinDetails(String? allergies, String? comment) async {
    try {
      await apiClient.put(
        '/analyse/save-skin-details',
        data: {'allergies': allergies, 'comment': comment},
      );
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    }
  }

  @override
  Future<void> saveSkinType(List<String>? skinTypes) async {
    try {
      await apiClient.post(
        '/analyse/save-skin-type',
        data: {'skin_name': skinTypes},
      );
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    }
  }

  @override
  Future<List<SkinTypeModel>> getSkinTypes(String lang) async {
    try {
      final response = await apiClient.get(
        '/analyse/skin-types',
        queryParameters: {'lang': lang},
      );

      return (response.data as List)
          .map((item) => SkinTypeModel.fromJson(item))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    }
  }

  @override
  Future<void> submitSkinRating(int rating) async {
    try {
      await apiClient.post('/analyse/skin-rating', data: {'rating': rating});
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    }
  }
}
