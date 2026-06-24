import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/account/domain/repositories/favorites_repository.dart';

class ToggleLikeUseCase {
  final FavoritesRepository repository;

  ToggleLikeUseCase(this.repository);

  Future<Either<Failure, bool>> call(int userId, int cosmeticId) async {
    return await repository.toggleLike(userId, cosmeticId);
  }
}
