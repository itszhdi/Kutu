import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_item_entity.dart';

class CareItemModel extends CareItemEntity {
  const CareItemModel({
    required super.careId,
    required super.step,
    required super.period,
    required super.startUsage,
    required super.cosmetic,
  });

  factory CareItemModel.fromJson(Map<String, dynamic> json) {
    final isUserProduct = json['user_cosmetic'] != null;
    final rawData = json['cosmetic'] ?? json['user_cosmetic'] ?? {};
    final Map<String, dynamic> cosmeticMap = Map<String, dynamic>.from(rawData);

    cosmeticMap['cosmetic_id'] ??=
        cosmeticMap['user_cosmetic_id'] ?? cosmeticMap['id'] ?? 0;

    cosmeticMap['is_user_product'] ??= isUserProduct;
    cosmeticMap['price'] ??= '0';
    cosmeticMap['rating'] ??= 0.0;
    cosmeticMap['category'] ??= '';
    cosmeticMap['type'] ??= '';
    cosmeticMap['brand'] ??= '';

    cosmeticMap['product_name'] ??= 'Удаленный продукт';

    return CareItemModel(
      careId: json['care_id'],
      step: json['step'],
      period: json['period'],
      startUsage: DateTime.parse(json['start_usage']),
      cosmetic: ProductModel.fromJson(cosmeticMap),
    );
  }
}
