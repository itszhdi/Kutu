import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/search/data/datasources/search_remote_datasource.dart';
import 'package:kutu_frontend/features/search/data/models/brand_model.dart';
import 'package:kutu_frontend/features/search/data/models/category_model.dart';
import 'package:kutu_frontend/features/search/data/models/cosmetic_type_model.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';
import 'package:kutu_frontend/features/search/domain/repositories/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProductModel>> getPopularProducts() async {
    try {
      return await remoteDataSource.getPopularProducts();
    } catch (e) {
      rethrow;
    }
  }

  @override
  List<ProductModel> searchProducts(List<ProductModel> products, String query) {
    if (query.isEmpty) return products;

    final lowerQuery = query.toLowerCase();
    return products.where((product) {
      return product.productName.toLowerCase().contains(lowerQuery) ||
          product.brand.toLowerCase().contains(lowerQuery) ||
          product.category.toLowerCase().contains(lowerQuery) ||
          (product.description?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }

  @override
  Future<List<ProductModel>> filterProducts(FilterParamsModel params) async {
    try {
      return await remoteDataSource.filterProducts(params);
    } catch (e) {
      // залогировать ошибку здесь
      rethrow;
    }
  }

  @override
  Future<List<BrandModel>> getAllBrands() async {
    try {
      return await remoteDataSource.getAllBrands();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<CategoryModel>> getAllCategories() async {
    try {
      return await remoteDataSource.getAllCategories();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<SkinTypeModel>> getAllSkinTypes() async {
    try {
      return await remoteDataSource.getAllSkinTypes();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<CosmeticTypeModel>> getAllCosmeticTypes() async {
    try {
      return await remoteDataSource.getAllCosmeticTypes();
    } catch (e) {
      rethrow;
    }
  }
}
