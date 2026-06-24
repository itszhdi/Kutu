import 'package:kutu_frontend/features/home/domain/entities/article.dart';

abstract class ArticleRepository {
  Future<List<ArticleEntity>> getRandomArticles();
}
