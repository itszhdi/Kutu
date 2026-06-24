import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:kutu_frontend/features/home/data/models/article_model.dart';

class ArticleRemoteDataSource {
  final Dio dio;

  ArticleRemoteDataSource({required this.dio});

  Future<List<ArticleModel>> getRandomArticles() async {
    try {
      final response = await dio.get('$api/articles/random');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ArticleModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load articles');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
