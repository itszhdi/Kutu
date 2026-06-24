import 'package:kutu_frontend/features/product/domain/entities/brand.dart';

class BrandModel extends Brand {
  const BrandModel({
    required super.brandId,
    required super.brandName,
    required super.country,
    super.address,
    super.description,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      brandId: json['brand_id'] as int,
      brandName: json['brand_name'] as String,
      country: json['country'] as String,
      address: json['address'] as String?,
      description: json['description'] as String?,
    );
  }
}
