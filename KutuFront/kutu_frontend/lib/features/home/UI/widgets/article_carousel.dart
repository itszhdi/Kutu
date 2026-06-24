import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/home/UI/widgets/articles.dart';
import 'package:kutu_frontend/features/home/domain/entities/article.dart';

class ArticleCarousel extends StatelessWidget {
  final List<ArticleEntity> articles;

  const ArticleCarousel({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        scrollDirection: Axis.horizontal,
        itemCount: articles.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return ArticleCard(article: articles[index]);
        },
      ),
    );
  }
}
