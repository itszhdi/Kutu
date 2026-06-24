import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/search/data/models/brand_model.dart';
import 'package:kutu_frontend/features/search/data/models/category_model.dart';
import 'package:kutu_frontend/features/search/data/models/cosmetic_type_model.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';
import 'package:kutu_frontend/features/search/data/models/type_model.dart';

abstract class SearchRepository {
  Future<List<ProductModel>> getPopularProducts();

  List<ProductModel> searchProducts(List<ProductModel> products, String query);

  Future<List<ProductModel>> filterProducts(FilterParamsModel params);
  Future<List<BrandModel>> getAllBrands();
  Future<List<CategoryModel>> getAllCategories();
  Future<List<SkinTypeModel>> getAllSkinTypes();
  Future<List<CosmeticTypeModel>> getAllCosmeticTypes();
}
