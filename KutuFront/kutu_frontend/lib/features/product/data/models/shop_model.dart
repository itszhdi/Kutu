import 'package:kutu_frontend/features/product/domain/entities/shop.dart';

class ShopModel extends Shop {
  const ShopModel({
    required super.shopId,
    required super.shopName,
    required super.link,
    required super.cosmeticId,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      shopId: json['shop_id'],
      shopName: json['shop_name'],
      link: json['link'],
      cosmeticId: json['cosmetic_id'],
    );
  }
}
