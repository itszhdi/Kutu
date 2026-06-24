import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/home/UI/views/article_view.dart';
import 'package:kutu_frontend/features/home/domain/entities/article.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class ArticlePage extends StatelessWidget {
  final ArticleEntity article;

  const ArticlePage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: LayerAppBar(title: S.of(context).interestingSection),
      body: ArticleView(article: article),
    );
  }
}
