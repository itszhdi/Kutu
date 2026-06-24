part of 'product_bloc.dart';

class ProductEvent {}

class TopProductsFetched extends ProductEvent {}

class ProductFetchedById extends ProductEvent {
  final int id;
  ProductFetchedById(this.id);
}

class UserBestProductsFetched extends ProductEvent {}

class SimilarProductsFetched extends ProductEvent {
  final int cosmeticId;
  SimilarProductsFetched(this.cosmeticId);
}

class ForYouProductsFetched extends ProductEvent {}

class ProductViewTracked extends ProductEvent {
  final int cosmeticId;
  ProductViewTracked(this.cosmeticId);
}

class BrandFetchedById extends ProductEvent {
  final int brandId;
  BrandFetchedById(this.brandId);
}

class BrandProductsFetched extends ProductEvent {
  final int brandId;
  BrandProductsFetched(this.brandId);
}
