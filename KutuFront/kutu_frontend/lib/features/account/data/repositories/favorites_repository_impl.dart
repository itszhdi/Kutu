import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/account/data/datasources/favorites_remote_datasource.dart';
import 'package:kutu_frontend/features/account/domain/repositories/favorites_repository.dart';

import 'package:kutu_frontend/features/product/data/models/product_model.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDataSource remoteDataSource;

  FavoritesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProductModel>>> getUserLikes(int userId) async {
    try {
      final result = await remoteDataSource.getUserLikes(userId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> toggleLike(int userId, int cosmeticId) async {
    try {
      final result = await remoteDataSource.toggleLike(userId, cosmeticId);
      return Right(result.isLiked);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
