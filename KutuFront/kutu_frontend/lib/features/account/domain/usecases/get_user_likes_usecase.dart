import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/account/domain/repositories/favorites_repository.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';

class GetUserLikesUseCase {
  final FavoritesRepository repository;

  GetUserLikesUseCase(this.repository);

  Future<Either<Failure, List<ProductModel>>> call(int userId) async {
    return await repository.getUserLikes(userId);
  }
}
