// articles_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kutu_frontend/features/home/domain/entities/article.dart';
import 'package:kutu_frontend/features/home/domain/repositories/article_repository.dart';

part 'articles_event.dart';
part 'articles_state.dart';

class ArticlesBloc extends Bloc<ArticlesEvent, ArticlesState> {
  final ArticleRepository repository;

  ArticlesBloc({required this.repository}) : super(ArticlesInitial()) {
    on<LoadRandomArticles>((event, emit) async {
      emit(ArticlesLoading());
      try {
        final articles = await repository.getRandomArticles();
        emit(ArticlesLoaded(articles));
      } catch (e) {
        emit(ArticlesError(e.toString()));
      }
    });
  }
}
