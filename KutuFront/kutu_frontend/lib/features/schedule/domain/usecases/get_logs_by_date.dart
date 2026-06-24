import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';
import 'package:kutu_frontend/features/schedule/data/models/daily_log_model.dart';

class GetLogsByDateUseCase {
  final CareRepository repository;
  GetLogsByDateUseCase(this.repository);

  Future<Either<Failure, List<DailyLogModel>>> call(DateTime date) {
    return repository.getLogsByDate(date);
  }
}
