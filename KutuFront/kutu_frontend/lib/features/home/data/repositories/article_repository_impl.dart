import 'package:kutu_frontend/features/home/data/datasources/article_remote_data_source.dart';
import 'package:kutu_frontend/features/home/domain/entities/article.dart';

import 'package:kutu_frontend/features/home/domain/repositories/article_repository.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final ArticleRemoteDataSource remoteDataSource;

  ArticleRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ArticleEntity>> getRandomArticles() async {
    return await remoteDataSource.getRandomArticles();
  }
}
