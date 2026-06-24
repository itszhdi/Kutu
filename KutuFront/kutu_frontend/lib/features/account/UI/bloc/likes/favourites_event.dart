part of 'favorites_bloc.dart';

abstract class FavoritesEvent {}

class LoadFavoritesEvent extends FavoritesEvent {
  final int userId;
  LoadFavoritesEvent(this.userId);
}

class ToggleFavoriteEvent extends FavoritesEvent {
  final int userId;
  final Product product;

  ToggleFavoriteEvent({required this.userId, required this.product});
}

class UpdateFavoritesFilter extends FavoritesEvent {
  final String? brand;
  final String? category;
  final FavoritesSortType? sortType;

  UpdateFavoritesFilter({this.brand, this.category, this.sortType});
}
