import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/data/datasources/care_remote_data_source.dart';
import 'package:kutu_frontend/features/schedule/data/models/daily_log_model.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/advice_responce.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_item_entity.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_save_request.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class CareRepositoryImpl implements CareRepository {
  final ICareRemoteDataSource remoteDataSource;

  CareRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> saveCareRoutine(
    List<CareSaveRequestItem> items,
  ) async {
    try {
      await remoteDataSource.saveCareRoutine(items);
      return const Right(null);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data['detail'] ?? e.message ?? 'Ошибка сохранения',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CareItemEntity>>> getMyCare() async {
    try {
      final items = await remoteDataSource.getMyCare();
      return Right(items);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data['detail'] ?? e.message ?? 'Ошибка загрузки',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCareItem(int careId) async {
    try {
      await remoteDataSource.deleteCareItem(careId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data['detail'] ?? e.message ?? 'Ошибка удаления',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addCareItem(
    int cosmeticId, {
    int? replaceCareId,
  }) async {
    try {
      await remoteDataSource.addCareItem(
        cosmeticId,
        replaceCareId: replaceCareId,
      );
      return const Right(null);
    } on ReplaceCategoryException catch (e) {
      return Left(ReplaceCategoryFailure(e.message));
    } on ReplaceMaxException catch (e) {
      return Left(ReplaceMaxFailure(e.message));
    } on ConflictException catch (e) {
      return Left(ConflictFailure(e.message, conflictingProducts: e.conflictingProducts));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  @override
  Future<Either<Failure, List<DailyLogModel>>> getLogsByDate(
    DateTime date,
  ) async {
    try {
      final logs = await remoteDataSource.getLogsByDate(_formatDate(date));
      return Right(logs);
    } on DioException catch (e) {
      return Left(
        ServerFailure(e.response?.data['detail'] ?? 'Ошибка загрузки логов'),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> toggleRoutineLog(
    int careId,
    DateTime date,
    String period,
    bool isCompleted,
  ) async {
    try {
      await remoteDataSource.toggleRoutineLog(
        careId,
        _formatDate(date),
        period,
        isCompleted,
      );
      return const Right(null);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data['detail'] ?? 'Ошибка сохранения статуса',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addUserCosmeticToCare(
    int userCosmeticId, {
    int? replaceCareId,
  }) async {
    try {
      await remoteDataSource.addUserCosmeticToCare(
        userCosmeticId,
        replaceCareId: replaceCareId,
      );
      return const Right(null);
    } on ReplaceCategoryException catch (e) {
      return Left(ReplaceCategoryFailure(e.message));
    } on ReplaceMaxException catch (e) {
      return Left(ReplaceMaxFailure(e.message));
    } on ConflictException catch (e) {
      return Left(ConflictFailure(e.message, conflictingProducts: e.conflictingProducts));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DailyTipsResponseModel>> getDailyTips({
    double? lat,
    double? lon,
  }) async {
    try {
      final result = await remoteDataSource.getDailyTips(lat: lat, lon: lon);
      return Right(result);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data['detail'] ?? e.message ?? 'Ошибка загрузки советов',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
