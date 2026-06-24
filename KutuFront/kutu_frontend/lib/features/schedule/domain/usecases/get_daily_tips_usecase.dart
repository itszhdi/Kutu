import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/advice_responce.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class GetDailyTipsUseCase {
  final CareRepository repository;

  GetDailyTipsUseCase(this.repository);

  Future<Either<Failure, DailyTipsResponseModel>> call({
    double? lat,
    double? lon,
  }) {
    return repository.getDailyTips(lat: lat, lon: lon);
  }
}
