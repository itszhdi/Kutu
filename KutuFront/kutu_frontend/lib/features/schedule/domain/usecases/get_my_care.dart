import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_item_entity.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';

class GetMyCareUseCase {
  final CareRepository repository;
  GetMyCareUseCase(this.repository);

  Future<Either<Failure, List<CareItemEntity>>> call() {
    return repository.getMyCare();
  }
}
