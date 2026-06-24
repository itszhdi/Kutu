import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class ToggleRoutineLogUseCase {
  final CareRepository repository;
  ToggleRoutineLogUseCase(this.repository);

  Future<Either<Failure, void>> call(
    int careId,
    DateTime date,
    String period,
    bool isCompleted,
  ) {
    return repository.toggleRoutineLog(careId, date, period, isCompleted);
  }
}
