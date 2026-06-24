import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/home/domain/entities/article.dart';

class ArticleView extends StatelessWidget {
  final ArticleEntity article;

  const ArticleView({required this.article});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              article.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 250,
                color: Theme.of(context).colorScheme.onSurface,
                child: Icon(
                  Icons.broken_image,
                  size: 50,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
          Text(
            article.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 10),

          Divider(color: Theme.of(context).colorScheme.outline),

          const SizedBox(height: 10),

          Text(
            article.text,
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
