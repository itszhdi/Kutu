import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:kutu_frontend/features/home/domain/entities/article.dart';

class ArticleModel extends ArticleEntity {
  const ArticleModel({
    required super.id,
    required super.title,
    required super.text,
    required super.imageUrl,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    String extractedImage = '';
    if (json['photos'] != null && json['photos']['images'] is List) {
      final List images = json['photos']['images'];
      if (images.isNotEmpty) {
        extractedImage = buildStaticUrl(images.first as String?);
      }
    }

    return ArticleModel(
      id: json['article_id'] ?? 0,
      title: json['article_name'] ?? 'No Title',
      text: json['article_text'] ?? '',
      imageUrl: extractedImage,
    );
  }
}
