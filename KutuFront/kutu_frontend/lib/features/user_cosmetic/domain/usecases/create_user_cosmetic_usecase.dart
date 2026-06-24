import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/entities/create_user_cosmetic_params.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/repositories/user_cosmetic_repository.dart';

class CreateUserCosmeticUseCase {
  final UserCosmeticRepository repository;

  CreateUserCosmeticUseCase(this.repository);

  Future<Either<Failure, Product>> call(CreateUserCosmeticParams params) {
    return repository.createUserCosmetic(params);
  }
}
