import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/errors/exceptions.dart';
import 'package:kutu_frontend/features/product/data/models/brand_model.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/features/product/data/models/shop_model.dart';

abstract class CosmeticRemoteDataSource {
  Future<List<ProductModel>> getTopProducts();
  Future<ProductModel> getProductById(int id);
  Future<List<ProductModel>> getSimilarProducts(int cosmeticId);
  Future<List<ProductModel>> getForYouProducts();
  Future<void> trackProductView(int cosmeticId);
  Future<List<ShopModel>> getProductShops(int cosmeticId);
  Future<List<ProductModel>> getUserBestProducts();
  Future<BrandModel> getBrandById(int brandId);
  Future<List<ProductModel>> getBrandProducts(int brandId);
}

class CosmeticRemoteDataSourceImpl implements CosmeticRemoteDataSource {
  final ApiClient _apiClient;

  CosmeticRemoteDataSourceImpl(this._apiClient);

  @override
  Future<List<ProductModel>> getTopProducts() async {
    try {
      final response = await _apiClient.get('/cosmetics/top-products');
      final List data = response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await _apiClient.get('/cosmetics/product/$id');
      return ProductModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  String _handleError(DioException e) {
    final data = e.response?.data;
    if (data != null) {
      if (data['detail'] != null) {
        return data['detail'].toString();
      }
      if (data['message'] != null) {
        return data['message'].toString();
      }
    }
    return 'Ошибка соединения с сервером: ${e.message}';
  }

  @override
  Future<List<ProductModel>> getSimilarProducts(int cosmeticId) async {
    try {
      final response = await _apiClient.get('/cosmetics/$cosmeticId/similar');
      final List data = response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ProductModel>> getForYouProducts() async {
    try {
      final response = await _apiClient.get('/cosmetics/for-you');
      final List data = response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> trackProductView(int cosmeticId) async {
    try {
      await _apiClient.post('/cosmetics/$cosmeticId/view');
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ShopModel>> getProductShops(int cosmeticId) async {
    try {
      final response = await _apiClient.get('/cosmetics/$cosmeticId/shops');
      final List data = response.data;
      return data.map((item) => ShopModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ProductModel>> getUserBestProducts() async {
    try {
      final response = await _apiClient.get('/cosmetics/user-best');
      final List data = response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<BrandModel> getBrandById(int brandId) async {
    try {
      final response = await _apiClient.get('/cosmetics/brand/$brandId');
      return BrandModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ProductModel>> getBrandProducts(int brandId) async {
    try {
      final response = await _apiClient.get('/cosmetics/brand/$brandId/products');
      final List data = response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw ServerException(_handleError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
