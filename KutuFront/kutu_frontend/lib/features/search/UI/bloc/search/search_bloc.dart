import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';
import 'package:kutu_frontend/features/search/domain/repositories/search_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository searchRepository;

  SearchBloc({required this.searchRepository}) : super(SearchInitial()) {
    // Инициализация (загрузка популярных)
    on<SearchInitialized>((event, emit) async {
      emit(const SearchLoading());
      try {
        final products = await searchRepository.getPopularProducts();
        emit(
          SearchSuccess(
            products: products,
            filteredProducts: products,
            activeFilters: FilterParamsModel.empty(),
          ),
        );
      } catch (e) {
        emit(SearchFailure(e.toString()));
      }
    });

    // Поиск по тексту
    on<SearchQueryChanged>((event, emit) {
      if (state is SearchSuccess) {
        final currentState = state as SearchSuccess;
        final filtered = searchRepository.searchProducts(
          currentState.products,
          event.query,
        );
        emit(
          SearchSuccess(
            products: currentState.products,
            filteredProducts: filtered,
            activeFilters: currentState.activeFilters,
          ),
        );
      }
    });

    // Применение фильтров
    on<SearchFilterApplied>((event, emit) async {
      emit(SearchLoading(activeFilters: event.params));

      try {
        final products = await searchRepository.filterProducts(event.params);

        emit(
          SearchSuccess(
            products: products,
            filteredProducts: products,
            activeFilters: event.params,
          ),
        );
      } catch (e) {
        emit(SearchFailure(e.toString(), activeFilters: event.params));
      }
    });
  }
}
