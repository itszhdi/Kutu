part of 'filter_bloc.dart';

abstract class FilterState {}

class FilterInitial extends FilterState {}

class FilterLoading extends FilterState {}

class FilterOptionsLoaded extends FilterState {
  final List<String> brands;
  final List<String> categories;
  final List<String> skinTypes;

  FilterOptionsLoaded({
    required this.brands,
    required this.categories,
    required this.skinTypes,
  });
}

class FilterSuccess extends FilterState {
  final List<ProductModel> products;
  FilterSuccess(this.products);
}

class FilterFailure extends FilterState {
  final String error;
  FilterFailure(this.error);
}
