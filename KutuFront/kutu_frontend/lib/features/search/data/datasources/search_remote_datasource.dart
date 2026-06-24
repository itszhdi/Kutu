import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/search/data/models/brand_model.dart';
import 'package:kutu_frontend/features/search/data/models/category_model.dart';
import 'package:kutu_frontend/features/search/data/models/cosmetic_type_model.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<ProductModel>> getPopularProducts();

  Future<List<ProductModel>> filterProducts(FilterParamsModel params);
  Future<List<BrandModel>> getAllBrands();
  Future<List<CategoryModel>> getAllCategories();
  Future<List<SkinTypeModel>> getAllSkinTypes();
  Future<List<CosmeticTypeModel>> getAllCosmeticTypes();
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final ApiClient apiClient;

  SearchRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<ProductModel>> getPopularProducts() async {
    try {
      final response = await apiClient.get('/cosmetics/popular-products');

      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  @override
  Future<List<ProductModel>> filterProducts(FilterParamsModel params) async {
    try {
      final response = await apiClient.post(
        '/cosmetics/filter',
        data: params.toJson(),
      );
      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Filter failed: $e');
    }
  }

  @override
  Future<List<BrandModel>> getAllBrands() async {
    final response = await apiClient.get('/cosmetics/all-brands');
    return (response.data as List).map((e) => BrandModel.fromJson(e)).toList();
  }

  @override
  Future<List<CategoryModel>> getAllCategories() async {
    final response = await apiClient.get('/cosmetics/all-categories');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<SkinTypeModel>> getAllSkinTypes() async {
    final response = await apiClient.get('/cosmetics/all-skin-types');
    return (response.data as List)
        .map((e) => SkinTypeModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<CosmeticTypeModel>> getAllCosmeticTypes() async {
    final response = await apiClient.get('/cosmetics/all-types');
    return (response.data as List)
        .map((e) => CosmeticTypeModel.fromJson(e))
        .toList();
  }
}
