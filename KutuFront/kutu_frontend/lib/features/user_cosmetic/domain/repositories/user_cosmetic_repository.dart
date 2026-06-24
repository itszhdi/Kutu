import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/entities/create_user_cosmetic_params.dart';

abstract class UserCosmeticRepository {
  Future<Either<Failure, Product>> createUserCosmetic(
    CreateUserCosmeticParams params,
  );

  Future<Either<Failure, Product>> updateUserCosmetic(
    int id,
    CreateUserCosmeticParams params,
  );
}
