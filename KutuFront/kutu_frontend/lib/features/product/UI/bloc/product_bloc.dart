import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/product/domain/entities/brand.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/product/domain/repositories/cosmetic_repository.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final CosmeticRepository repository;

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<TopProductsFetched>((event, emit) async {
      emit(ProductLoading());
      final result = await repository.getTopProducts();
      result.fold(
        (failure) => emit(ProductFailure(failure.message)),
        (products) => emit(TopProductsSuccess(products)),
      );
    });

    on<ProductFetchedById>((event, emit) async {
      emit(ProductLoading());
      final result = await repository.getProductById(event.id);

      result.fold(
        (failure) => emit(ProductFailure(failure.message)),
        (product) => emit(ProductSuccess(product)),
      );
    });

    on<UserBestProductsFetched>((event, emit) async {
      emit(ProductLoading());
      final result = await repository.getUserBestProducts();
      result.fold(
        (failure) => emit(ProductFailure(failure.message)),
        (products) => emit(UserBestProductsSuccess(products)),
      );
    });

    on<SimilarProductsFetched>((event, emit) async {
      emit(ProductLoading());
      final result = await repository.getSimilarProducts(event.cosmeticId);
      result.fold(
        (failure) => emit(ProductFailure(failure.message)),
        (products) => emit(SimilarProductsSuccess(products)),
      );
    });

    on<ForYouProductsFetched>((event, emit) async {
      emit(ProductLoading());
      final result = await repository.getForYouProducts();
      result.fold(
        (failure) => emit(ProductFailure(failure.message)),
        (products) => emit(ForYouProductsSuccess(products)),
      );
    });

    on<ProductViewTracked>((event, emit) async {
      await repository.trackProductView(event.cosmeticId);
    });

    on<BrandFetchedById>((event, emit) async {
      emit(ProductLoading());
      final result = await repository.getBrandById(event.brandId);
      result.fold(
        (failure) => emit(ProductFailure(failure.message)),
        (brand) => emit(BrandDetailSuccess(brand)),
      );
    });

    on<BrandProductsFetched>((event, emit) async {
      emit(ProductLoading());
      final result = await repository.getBrandProducts(event.brandId);
      result.fold(
        (failure) => emit(ProductFailure(failure.message)),
        (products) => emit(BrandProductsSuccess(products)),
      );
    });
  }
}
