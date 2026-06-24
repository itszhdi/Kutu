import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/recommendations/data/datasources/recommendation_remote_data_source.dart';
import 'package:kutu_frontend/features/recommendations/domain/entities/recommendation_step.dart';
import 'package:kutu_frontend/features/recommendations/domain/repositories/recommendation_repository.dart';

class RecommendationRepositoryImpl implements RecommendationRepository {
  final RecommendationRemoteDataSource remoteDataSource;

  RecommendationRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<RecommendationStep>>> getRecommendations({
    String? brandCountry,
    String? sortBy,
  }) async {
    try {
      final recs = await remoteDataSource.getRecommendations(
        brandCountry: brandCountry,
        sortBy: sortBy,
      );
      return right(recs);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> generateRecommendations() async {
    try {
      await remoteDataSource.generateRecommendations();
      return right(null);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getRecommendationCountries() async {
    try {
      final countries = await remoteDataSource.getRecommendationCountries();
      return right(countries);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    }
  }
}
