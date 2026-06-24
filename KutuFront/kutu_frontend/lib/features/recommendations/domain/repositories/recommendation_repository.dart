import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/recommendations/domain/entities/recommendation_step.dart';

abstract class RecommendationRepository {
  Future<Either<Failure, List<RecommendationStep>>> getRecommendations({
    String? brandCountry,
    String? sortBy,
  });
  Future<Either<Failure, void>> generateRecommendations();
  Future<Either<Failure, List<String>>> getRecommendationCountries();
}
