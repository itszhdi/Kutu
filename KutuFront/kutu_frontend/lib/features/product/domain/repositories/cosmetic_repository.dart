import 'package:dartz/dartz.dart';
import 'package:kutu_frontend/core/errors/failures.dart';
import 'package:kutu_frontend/features/product/domain/entities/brand.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';
import 'package:kutu_frontend/features/product/domain/entities/shop.dart';

abstract class CosmeticRepository {
  Future<Either<Failure, List<Product>>> getTopProducts();
  Future<Either<Failure, Product>> getProductById(int id);
  Future<Either<Failure, List<Product>>> getSimilarProducts(int cosmeticId);
  Future<Either<Failure, List<Product>>> getForYouProducts();
  Future<Either<Failure, void>> trackProductView(int cosmeticId);
  Future<Either<Failure, List<Shop>>> getProductShops(int cosmeticId);
  Future<Either<Failure, List<Product>>> getUserBestProducts();
  Future<Either<Failure, Brand>> getBrandById(int brandId);
  Future<Either<Failure, List<Product>>> getBrandProducts(int brandId);
}
