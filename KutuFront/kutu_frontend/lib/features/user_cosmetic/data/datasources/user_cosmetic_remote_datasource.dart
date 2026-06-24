import 'package:dio/dio.dart';
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/entities/create_user_cosmetic_params.dart';

abstract class UserCosmeticRemoteDataSource {
  Future<ProductModel> createUserCosmetic(CreateUserCosmeticParams params);
  Future<ProductModel> updateUserCosmetic(
    int id,
    CreateUserCosmeticParams params,
  );
}

class UserCosmeticRemoteDataSourceImpl implements UserCosmeticRemoteDataSource {
  final ApiClient _apiClient;

  UserCosmeticRemoteDataSourceImpl(this._apiClient);

  @override
  Future<ProductModel> createUserCosmetic(
    CreateUserCosmeticParams params,
  ) async {
    final formData = FormData.fromMap({
      'product_name': params.productName,
      'category_id': params.categoryId,
      'type_id': params.typeId,
      if (params.composition != null && params.composition!.isNotEmpty)
        'composition': params.composition,
      if (params.brand != null && params.brand!.isNotEmpty)
        'brand': params.brand,
    });

    if (params.photo != null) {
      formData.files.add(
        MapEntry('photo', await MultipartFile.fromFile(params.photo!.path)),
      );
    }

    final response = await _apiClient.dio.post(
      '/user-cosmetics/',
      data: formData,
      options: Options(headers: {'Content-Type': 'multipart/form-data'}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return _parseResponse(response.data);
    } else {
      throw Exception('Failed to create user cosmetic');
    }
  }

  @override
  Future<ProductModel> updateUserCosmetic(
    int id,
    CreateUserCosmeticParams params,
  ) async {
    final formData = FormData.fromMap({
      'product_name': params.productName,
      'category_id': params.categoryId,
      'type_id': params.typeId,
      if (params.composition != null && params.composition!.isNotEmpty)
        'composition': params.composition,
      if (params.brand != null && params.brand!.isNotEmpty)
        'brand': params.brand,
    });

    if (params.photo != null) {
      formData.files.add(
        MapEntry('photo', await MultipartFile.fromFile(params.photo!.path)),
      );
    }

    final response = await _apiClient.dio.put(
      '/user-cosmetics/$id',
      data: formData,
      options: Options(headers: {'Content-Type': 'multipart/form-data'}),
    );

    if (response.statusCode == 200) {
      return _parseResponse(response.data);
    } else {
      throw Exception('Failed to update user cosmetic');
    }
  }

  ProductModel _parseResponse(dynamic data) {
    final json = (data as Map).cast<String, dynamic>();

    int _asInt(dynamic v, [int fallback = 0]) {
      if (v is int) return v;
      if (v is num) return v.toInt();
      if (v is String) return int.tryParse(v) ?? fallback;
      return fallback;
    }

    int? _asIntOrNull(dynamic v) {
      if (v == null) return null;
      if (v is int) return v;
      if (v is num) return v.toInt();
      if (v is String) return int.tryParse(v);
      return null;
    }

    double _asDouble(dynamic v, [double fallback = 0.0]) {
      if (v is double) return v;
      if (v is num) return v.toDouble();
      if (v is String) return double.tryParse(v) ?? fallback;
      return fallback;
    }

    String _asString(dynamic v, [String fallback = '']) {
      if (v == null) return fallback;
      return v.toString();
    }

    String? _asStringOrNull(dynamic v) => v?.toString();

    final rawPhoto = json['photo'];
    final photoUrl = rawPhoto == null ? '' : buildStaticUrl(rawPhoto.toString());

    return ProductModel(
      cosmeticId: _asInt(
        json['user_cosmetic_id'] ?? json['cosmetic_id'] ?? json['id'],
      ),
      productName: _asString(json['product_name']),
      composition: _asStringOrNull(json['composition']),
      description: _asStringOrNull(json['description']),
      usage: _asStringOrNull(json['usage']),
      purpose: _asStringOrNull(json['purpose']),
      price: _asString(json['price'], '0'),
      age: _asIntOrNull(json['age']),
      volume: _asIntOrNull(json['volume']),
      photo: photoUrl,
      category: _asString(json['category']),
      type: _asString(json['type']),
      brand: _asString(json['brand']),
      brandId: _asInt(json['brand_id']),
      brandCountry: _asStringOrNull(json['brand_country']),
      rating: _asDouble(json['rating']),
      isUserProduct: true,
    );
  }
}
