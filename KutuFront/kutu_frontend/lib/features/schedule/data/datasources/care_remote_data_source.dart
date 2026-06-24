import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/schedule/data/models/care_item_model.dart';
import 'package:kutu_frontend/features/schedule/data/models/daily_log_model.dart';
import 'package:kutu_frontend/features/schedule/data/models/daily_stat_model.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/advice_responce.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_save_request.dart';

abstract class ICareRemoteDataSource {
  Future<void> saveCareRoutine(List<CareSaveRequestItem> items);
  Future<List<CareItemModel>> getMyCare();
  Future<void> deleteCareItem(int careId);
  Future<List<DailyLogModel>> getLogsByDate(String date);
  Future<void> toggleRoutineLog(
    int careId,
    String date,
    String period,
    bool isCompleted,
  );
  Future<List<DailyStatModel>> getRoutineStatistics(
    String startDate,
    String endDate,
  );
  Future<DailyTipsResponseModel> getDailyTips({double? lat, double? lon});
  Future<void> addCareItem(int cosmeticId, {int? replaceCareId});
  Future<void> addUserCosmeticToCare(int userCosmeticId, {int? replaceCareId});
}

class CareRemoteDataSourceImpl implements ICareRemoteDataSource {
  final ApiClient apiClient;

  CareRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<void> saveCareRoutine(List<CareSaveRequestItem> items) async {
    final payload = {"items": items.map((e) => e.toJson()).toList()};
    await apiClient.post('/care/save', data: payload);
  }

  @override
  Future<List<CareItemModel>> getMyCare() async {
    final response = await apiClient.get('/care/my-care');
    final List<dynamic> data = response.data;
    return data.map((json) => CareItemModel.fromJson(json)).toList();
  }

  @override
  Future<void> addUserCosmeticToCare(
    int userCosmeticId, {
    int? replaceCareId,
  }) async {
    try {
      await apiClient.post(
        '/care/add-user-cosmetic',
        data: {
          "user_cosmetic_id": userCosmeticId,
          "replace_care_id": replaceCareId,
        },
      );
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data != null && data['detail'] is Map) {
        final code = data['detail']['code'];
        final msg = data['detail']['message'];
        if (code == 'REPLACE_CATEGORY') throw ReplaceCategoryException(msg);
        if (code == 'REPLACE_MAX') throw ReplaceMaxException(msg);
        if (code == 'CONFLICT') {
          final raw = data['detail']['conflicting_products'];
          final names = (raw as List).map((e) => e.toString()).toList();
          throw ConflictException(msg, conflictingProducts: names);
        }
        throw ServerException(msg);
      }
      throw ServerException(
        e.response?.data['detail']?.toString() ?? e.message ?? 'Ошибка сервера',
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteCareItem(int careId) async {
    await apiClient.delete('/care/$careId');
  }

  @override
  Future<List<DailyLogModel>> getLogsByDate(String date) async {
    final response = await apiClient.get(
      '/care/logs/date',
      queryParameters: {'target_date': date},
    );
    final List<dynamic> data = response.data;
    return data.map((json) => DailyLogModel.fromJson(json)).toList();
  }

  @override
  Future<void> toggleRoutineLog(
    int careId,
    String date,
    String period,
    bool isCompleted,
  ) async {
    await apiClient.post(
      '/care/logs/toggle',
      data: {
        "care_id": careId,
        "date": date,
        "period": period,
        "is_completed": isCompleted,
      },
    );
  }

  @override
  Future<List<DailyStatModel>> getRoutineStatistics(
    String startDate,
    String endDate,
  ) async {
    final response = await apiClient.get(
      '/care/logs/statistics',
      queryParameters: {'start_date': startDate, 'end_date': endDate},
    );
    final List<dynamic> data = response.data;
    return data.map((json) => DailyStatModel.fromJson(json)).toList();
  }

  @override
  Future<DailyTipsResponseModel> getDailyTips({
    double? lat,
    double? lon,
  }) async {
    final queryParams = <String, dynamic>{};
    if (lat != null) queryParams['lat'] = lat;
    if (lon != null) queryParams['lon'] = lon;

    final response = await apiClient.get(
      '/advice/daily-tips',
      queryParameters: queryParams.isNotEmpty ? queryParams : null,
    );

    return DailyTipsResponseModel.fromJson(response.data);
  }

  @override
  Future<void> addCareItem(int cosmeticId, {int? replaceCareId}) async {
    try {
      await apiClient.post(
        '/care/add-item',
        data: {"cosmetic_id": cosmeticId, "replace_care_id": replaceCareId},
      );
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data != null && data['detail'] is Map) {
        final code = data['detail']['code'];
        final msg = data['detail']['message'];
        if (code == 'REPLACE_CATEGORY') throw ReplaceCategoryException(msg);
        if (code == 'REPLACE_MAX') throw ReplaceMaxException(msg);
        if (code == 'CONFLICT') {
          final raw = data['detail']['conflicting_products'];
          final names = (raw as List).map((e) => e.toString()).toList();
          throw ConflictException(msg, conflictingProducts: names);
        }
        throw ServerException(msg);
      }
      throw ServerException(
        e.response?.data['detail']?.toString() ?? e.message ?? 'Ошибка сервера',
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
