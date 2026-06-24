import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.cosmeticId,
    required super.productName,
    super.composition,
    super.description,
    super.usage,
    super.purpose,
    required super.price,
    super.age,
    super.volume,
    required super.photo,
    required super.category,
    required super.type,
    required super.brand,
    required super.brandId,
    super.brandCountry,
    super.rating = 0.0,
    super.isUserProduct = false,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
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

    return ProductModel(
      cosmeticId: _asInt(json['cosmetic_id']),
      productName: (json['product_name'] ?? '').toString(),
      composition: json['composition']?.toString(),
      description: json['description']?.toString(),
      usage: json['usage']?.toString(),
      purpose: json['purpose']?.toString(),
      price: (json['price'] ?? '0').toString(),
      age: _asIntOrNull(json['age']),
      volume: _asIntOrNull(json['volume']),
      photo: buildStaticUrl(json['photo']?.toString()),
      category: (json['category'] ?? '').toString(),
      type: (json['type'] ?? '').toString(),
      brand: (json['brand'] ?? '').toString(),
      brandId: _asInt(json['brand_id']),
      brandCountry: json['brand_country']?.toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      isUserProduct: json['is_user_product'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cosmetic_id': cosmeticId,
      'product_name': productName,
      'composition': composition,
      'description': description,
      'usage': usage,
      'purpose': purpose,
      'price': price,
      'age': age,
      'volume': volume,
      'photo': photo,
      'category': category,
      'type': type,
      'brand': brand,
      'brand_id': brandId,
      'brand_country': brandCountry,
      'rating': rating,
    };
  }
}
