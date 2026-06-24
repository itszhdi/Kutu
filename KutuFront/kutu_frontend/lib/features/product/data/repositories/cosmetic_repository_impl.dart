import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/product/data/datasources/cosmetic_remote_data_source.dart';
import 'package:kutu_frontend/features/product/domain/entities/brand.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/product/domain/entities/shop.dart';
import 'package:kutu_frontend/features/product/domain/repositories/cosmetic_repository.dart';

class CosmeticRepositoryImpl implements CosmeticRepository {
  final CosmeticRemoteDataSource remoteDataSource;

  CosmeticRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Product>>> getTopProducts() async {
    try {
      final products = await remoteDataSource.getTopProducts();
      return right(products);
    } on ServerException {
      return left(ServerFailure('Ошибка сервера при получении топа продуктов'));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> getProductById(int id) async {
    try {
      final product = await remoteDataSource.getProductById(id);
      return right(product);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      return left(ServerFailure('Не удалось загрузить товар: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getSimilarProducts(
    int cosmeticId,
  ) async {
    try {
      final products = await remoteDataSource.getSimilarProducts(cosmeticId);
      return right(products);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getForYouProducts() async {
    try {
      final products = await remoteDataSource.getForYouProducts();
      return right(products);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> trackProductView(int cosmeticId) async {
    try {
      await remoteDataSource.trackProductView(cosmeticId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Shop>>> getProductShops(int cosmeticId) async {
    try {
      final shops = await remoteDataSource.getProductShops(cosmeticId);
      return right(shops);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getUserBestProducts() async {
    try {
      final products = await remoteDataSource.getUserBestProducts();
      return right(products);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Brand>> getBrandById(int brandId) async {
    try {
      final brand = await remoteDataSource.getBrandById(brandId);
      return right(brand);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getBrandProducts(int brandId) async {
    try {
      final products = await remoteDataSource.getBrandProducts(brandId);
      return right(products);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
