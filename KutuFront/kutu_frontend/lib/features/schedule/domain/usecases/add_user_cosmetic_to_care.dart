import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class AddUserCosmeticToCareUseCase {
  final CareRepository repository;

  AddUserCosmeticToCareUseCase(this.repository);

  Future<Either<Failure, void>> call(int userCosmeticId, {int? replaceCareId}) {
    return repository.addUserCosmeticToCare(
      userCosmeticId,
      replaceCareId: replaceCareId,
    );
  }
}
