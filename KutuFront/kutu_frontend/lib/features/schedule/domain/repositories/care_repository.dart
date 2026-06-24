import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/data/models/daily_log_model.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/advice_responce.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_item_entity.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_save_request.dart';

abstract class CareRepository {
  Future<Either<Failure, void>> saveCareRoutine(
    List<CareSaveRequestItem> items,
  );
  Future<Either<Failure, List<CareItemEntity>>> getMyCare();
  Future<Either<Failure, void>> deleteCareItem(int careId);
  Future<Either<Failure, List<DailyLogModel>>> getLogsByDate(DateTime date);
  Future<Either<Failure, void>> toggleRoutineLog(
    int careId,
    DateTime date,
    String period,
    bool isCompleted,
  );
  Future<Either<Failure, DailyTipsResponseModel>> getDailyTips({
    double? lat,
    double? lon,
  });
  Future<Either<Failure, void>> addCareItem(
    int cosmeticId, {
    int? replaceCareId,
  });
  Future<Either<Failure, void>> addUserCosmeticToCare(
    int userCosmeticId, {
    int? replaceCareId,
  });
}
