import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/user_cosmetic/data/datasources/user_cosmetic_remote_datasource.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/entities/create_user_cosmetic_params.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/repositories/user_cosmetic_repository.dart';

class UserCosmeticRepositoryImpl implements UserCosmeticRepository {
  final UserCosmeticRemoteDataSource remoteDataSource;

  UserCosmeticRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Product>> createUserCosmetic(
    CreateUserCosmeticParams params,
  ) async {
    try {
      final product = await remoteDataSource.createUserCosmetic(params);
      return Right(product);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data['detail'] ?? e.message ?? 'Ошибка создания продукта',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> updateUserCosmetic(
    int id,
    CreateUserCosmeticParams params,
  ) async {
    try {
      final product = await remoteDataSource.updateUserCosmetic(id, params);
      return Right(product);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data['detail'] ?? e.message ?? 'Ошибка обновления продукта',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
