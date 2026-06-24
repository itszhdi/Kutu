import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/reviews_repository.dart';
import '../datasources/reviews_remote_datasource.dart';
import 'dart:io';

class ReviewsRepositoryImpl implements ReviewsRepository {
  final ReviewsRemoteDataSource remoteDataSource;

  ReviewsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ReviewEntity>> getReviews(int cosmeticId) async {
    return await remoteDataSource.fetchReviews(cosmeticId);
  }

  @override
  Future<List<ReviewEntity>> getMyReviews() async {
    return await remoteDataSource.fetchMyReviews();
  }

  @override
  Future<void> addReview({
    required int cosmeticId,
    required String username,
    required int mark,
    required String reviewText,
    required List<File> photos,
  }) async {
    return await remoteDataSource.postReview(
      cosmeticId: cosmeticId,
      username: username,
      mark: mark,
      reviewText: reviewText,
      photos: photos,
    );
  }

  @override
  Future<void> deleteReview(int reviewId) async {
    return await remoteDataSource.deleteReview(reviewId);
  }

  @override
  Future<ReviewEntity> updateReview({
    required int reviewId,
    required int mark,
    required String reviewText,
    List<File>? photos,
  }) async {
    return await remoteDataSource.updateReview(
      reviewId: reviewId,
      mark: mark,
      reviewText: reviewText,
      photos: photos,
    );
  }
}
