part of 'favorites_bloc.dart';

enum FavoritesSortType { none, priceAsc, priceDesc }

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<Product> originalProducts;
  final List<Product> displayProducts;

  final String? selectedBrand;
  final String? selectedCategory;
  final FavoritesSortType sortType;

  FavoritesLoaded({
    required this.originalProducts,
    required this.displayProducts,
    this.selectedBrand,
    this.selectedCategory,
    this.sortType = FavoritesSortType.none,
  });

  List<String> get availableBrands => originalProducts
      .map((e) => e.brand)
      .where((e) => e.isNotEmpty)
      .toSet()
      .toList();

  List<String> get availableCategories => originalProducts
      .map((e) => e.category)
      .where((e) => e.isNotEmpty)
      .toSet()
      .toList();

  FavoritesLoaded copyWith({
    List<Product>? originalProducts,
    List<Product>? displayProducts,
    String? selectedBrand,
    String? selectedCategory,
    FavoritesSortType? sortType,
  }) {
    return FavoritesLoaded(
      originalProducts: originalProducts ?? this.originalProducts,
      displayProducts: displayProducts ?? this.displayProducts,
      selectedBrand: selectedBrand,
      selectedCategory: selectedCategory,
      sortType: sortType ?? this.sortType,
    );
  }
}

class FavoritesError extends FavoritesState {
  final String message;
  FavoritesError(this.message);
}
