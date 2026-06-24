import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart' as di;
import 'package:kutu_frontend/features/home/UI/widgets/article_carousel.dart';
import 'package:kutu_frontend/features/home/UI/bloc/articles_bloc/articles_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';

class HomeArticlesSection extends StatelessWidget {
  const HomeArticlesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<ArticlesBloc>()..add(LoadRandomArticles()),
      child: BlocListener<LocaleCubit, Locale>(
        listener: (context, _) =>
            context.read<ArticlesBloc>().add(LoadRandomArticles()),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Text(
              S.of(context).interestingSection,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),

          SizedBox(
            height: 240,
            child: BlocBuilder<ArticlesBloc, ArticlesState>(
              builder: (context, state) {
                if (state is ArticlesLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ArticlesLoaded) {
                  return ArticleCarousel(articles: state.articles);
                } else if (state is ArticlesError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Text(
                        S.of(context).loadingError(state.message),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      ),
    );
  }
}
