import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, List<ProductModel>>> getUserLikes(int userId);
  Future<Either<Failure, bool>> toggleLike(int userId, int cosmeticId);
}
