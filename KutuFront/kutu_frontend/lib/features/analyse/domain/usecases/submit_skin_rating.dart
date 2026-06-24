import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';

class SubmitSkinRatingUseCase {
  final AnalyseRepository repository;
  SubmitSkinRatingUseCase(this.repository);

  Future<void> call(int rating) async {
    return await repository.submitSkinRating(rating);
  }
}
