part of 'search_bloc.dart';

abstract class SearchState {
  final FilterParamsModel? activeFilters;
  const SearchState({this.activeFilters});
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {
  const SearchLoading({super.activeFilters});
}

class SearchSuccess extends SearchState {
  final List<ProductModel> products;
  final List<ProductModel> filteredProducts;

  const SearchSuccess({
    required this.products,
    required this.filteredProducts,
    super.activeFilters,
  });
}

class SearchFailure extends SearchState {
  final String error;
  const SearchFailure(this.error, {super.activeFilters});
}
