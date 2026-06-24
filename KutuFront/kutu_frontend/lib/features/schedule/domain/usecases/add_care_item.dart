import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class AddCareItemUseCase {
  final CareRepository repository;
  AddCareItemUseCase(this.repository);

  Future<Either<Failure, void>> call(int cosmeticId, {int? replaceCareId}) {
    return repository.addCareItem(cosmeticId, replaceCareId: replaceCareId);
  }
}