import 'dart:io';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';

abstract class ReviewsRepository {
  Future<List<ReviewEntity>> getReviews(int cosmeticId);
  Future<List<ReviewEntity>> getMyReviews();

  Future<void> addReview({
    required int cosmeticId,
    required String username,
    required int mark,
    required String reviewText,
    required List<File> photos,
  });

  Future<void> deleteReview(int reviewId);

  Future<ReviewEntity> updateReview({
    required int reviewId,
    required int mark,
    required String reviewText,
    List<File>? photos,
  });
}
