import 'dart:io';
import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import '../models/review_model.dart';

class ReviewsRemoteDataSource {
  final ApiClient _apiClient;

  ReviewsRemoteDataSource(this._apiClient);

  Future<List<ReviewModel>> fetchReviews(int cosmeticId) async {
    final response = await _apiClient.get(
      '/reviews/all-product-reviews/$cosmeticId',
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      return data.map((json) => ReviewModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load reviews');
    }
  }

  Future<void> postReview({
    required int cosmeticId,
    required String username,
    required int mark,
    required String reviewText,
    required List<File> photos,
  }) async {
    final formData = FormData.fromMap({
      'cosmetic_id': cosmeticId,
      'username': username,
      'mark': mark,
      'review': reviewText,
    });

    for (var file in photos) {
      formData.files.add(
        MapEntry('photos', await MultipartFile.fromFile(file.path)),
      );
    }

    final response = await _apiClient.dio.post(
      '/reviews/add-review',
      data: formData,
      options: Options(headers: {'Content-Type': 'multipart/form-data'}),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to add review');
    }
  }

  Future<List<ReviewModel>> fetchMyReviews() async {
    final response = await _apiClient.get('/reviews/my-reviews');

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      return data.map((json) => ReviewModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load my reviews');
    }
  }

  Future<void> deleteReview(int reviewId) async {
    final response = await _apiClient.delete(
      '/reviews/delete-review/$reviewId',
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete review');
    }
  }

  Future<ReviewModel> updateReview({
    required int reviewId,
    required int mark,
    required String reviewText,
    List<File>? photos,
  }) async {
    final formData = FormData.fromMap({'mark': mark, 'review': reviewText});

    if (photos != null && photos.isNotEmpty) {
      for (var file in photos) {
        formData.files.add(
          MapEntry('photos', await MultipartFile.fromFile(file.path)),
        );
      }
    }

    final response = await _apiClient.dio.put(
      '/reviews/update-review/$reviewId',
      data: formData,
      options: Options(headers: {'Content-Type': 'multipart/form-data'}),
    );

    if (response.statusCode == 200) {
      return ReviewModel.fromJson(response.data);
    } else {
      throw Exception('Failed to update review');
    }
  }
}
