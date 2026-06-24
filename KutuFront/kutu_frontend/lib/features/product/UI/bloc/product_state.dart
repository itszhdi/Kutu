part of 'product_bloc.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class TopProductsSuccess extends ProductState {
  final List<Product> products;
  TopProductsSuccess(this.products);
}

class ProductSuccess extends ProductState {
  final Product product;
  ProductSuccess(this.product);
}

class ProductFailure extends ProductState {
  final String message;
  ProductFailure(this.message);
}

class SimilarProductsSuccess extends ProductState {
  final List<Product> products;
  SimilarProductsSuccess(this.products);
}

class ForYouProductsSuccess extends ProductState {
  final List<Product> products;
  ForYouProductsSuccess(this.products);
}

class UserBestProductsSuccess extends ProductState {
  final List<Product> products;
  UserBestProductsSuccess(this.products);
}

class BrandDetailSuccess extends ProductState {
  final Brand brand;
  BrandDetailSuccess(this.brand);
}

class BrandProductsSuccess extends ProductState {
  final List<Product> products;
  BrandProductsSuccess(this.products);
}
