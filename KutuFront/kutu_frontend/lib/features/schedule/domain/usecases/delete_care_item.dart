import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class DeleteCareItemUseCase {
  final CareRepository repository;
  DeleteCareItemUseCase(this.repository);

  Future<Either<Failure, void>> call(int careId) {
    return repository.deleteCareItem(careId);
  }
}
