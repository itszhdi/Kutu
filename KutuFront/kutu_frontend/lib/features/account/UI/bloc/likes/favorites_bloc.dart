import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/account/domain/usecases/get_user_likes_usecase.dart';
import 'package:kutu_frontend/features/account/domain/usecases/toggle_like_usecase.dart';

part 'favourites_event.dart';
part 'favourites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final GetUserLikesUseCase getUserLikes;
  final ToggleLikeUseCase toggleLike;

  FavoritesBloc({required this.getUserLikes, required this.toggleLike})
    : super(FavoritesInitial()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<UpdateFavoritesFilter>(_onUpdateFilter);
  }

  Future<void> _onLoadFavorites(
    LoadFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(FavoritesLoading());
    final result = await getUserLikes(event.userId);
    result.fold(
      (failure) => emit(FavoritesError("Ошибка загрузки избранного")),
      (products) => emit(
        FavoritesLoaded(originalProducts: products, displayProducts: products),
      ),
    );
  }

  Future<void> _onUpdateFilter(
    UpdateFavoritesFilter event,
    Emitter<FavoritesState> emit,
  ) async {
    if (state is FavoritesLoaded) {
      final currentState = state as FavoritesLoaded;

      String? newBrand = event.brand ?? currentState.selectedBrand;
      if (event.brand == '') newBrand = null;

      String? newCategory = event.category ?? currentState.selectedCategory;
      if (event.category == '') newCategory = null;

      FavoritesSortType newSort = event.sortType ?? currentState.sortType;

      final newDisplayList = _applyFiltersAndSort(
        currentState.originalProducts,
        newBrand,
        newCategory,
        newSort,
      );

      emit(
        FavoritesLoaded(
          originalProducts: currentState.originalProducts,
          displayProducts: newDisplayList,
          selectedBrand: newBrand,
          selectedCategory: newCategory,
          sortType: newSort,
        ),
      );
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    if (state is FavoritesLoaded) {
      final currentState = state as FavoritesLoaded;

      final isAlreadyLiked = currentState.originalProducts.any(
        (p) => p.cosmeticId == event.product.cosmeticId,
      );

      List<Product> updatedOriginalList;

      if (isAlreadyLiked) {
        updatedOriginalList = currentState.originalProducts
            .where((p) => p.cosmeticId != event.product.cosmeticId)
            .toList();
      } else {
        updatedOriginalList = List<Product>.from(currentState.originalProducts)
          ..add(event.product);
      }

      final updatedDisplayList = _applyFiltersAndSort(
        updatedOriginalList,
        currentState.selectedBrand,
        currentState.selectedCategory,
        currentState.sortType,
      );

      emit(
        FavoritesLoaded(
          originalProducts: updatedOriginalList,
          displayProducts: updatedDisplayList,
          selectedBrand: currentState.selectedBrand,
          selectedCategory: currentState.selectedCategory,
          sortType: currentState.sortType,
        ),
      );
    }

    // 2. Запрос на сервер
    final result = await toggleLike(event.userId, event.product.cosmeticId);

    result.fold(
      (failure) {
        // Если ошибка — откатываем состояние (перезагружаем список с сервера)
        add(LoadFavoritesEvent(event.userId));
      },
      (isSuccess) {
        // Успех, ничего делать не надо, UI уже обновлен
      },
    );
  }

  // Метод теперь принимает и возвращает List<Product>
  List<Product> _applyFiltersAndSort(
    List<Product> products,
    String? brand,
    String? category,
    FavoritesSortType sortType,
  ) {
    // Фильтрация
    List<Product> filtered = products.where((p) {
      final matchBrand = brand == null || (p.brand == brand);
      final matchCategory = category == null || (p.category == category);
      return matchBrand && matchCategory;
    }).toList();

    // Сортировка
    if (sortType == FavoritesSortType.priceAsc) {
      filtered.sort((a, b) {
        final priceA = double.tryParse(a.price) ?? 0;
        final priceB = double.tryParse(b.price) ?? 0;
        return priceA.compareTo(priceB);
      });
    } else if (sortType == FavoritesSortType.priceDesc) {
      filtered.sort((a, b) {
        final priceA = double.tryParse(a.price) ?? 0;
        final priceB = double.tryParse(b.price) ?? 0;
        return priceB.compareTo(priceA);
      });
    }

    return filtered;
  }
}
