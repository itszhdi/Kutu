import 'package:kutu_frontend/features/product/data/models/product_model.dart';

class DailyTipsResponseModel {
  final double tempCelsius;
  final int humidity;
  final String condition;
  final List<String> tips;
  final List<ProductModel> recommendedProducts;

  DailyTipsResponseModel({
    required this.tempCelsius,
    required this.humidity,
    required this.condition,
    required this.tips,
    required this.recommendedProducts,
  });

  factory DailyTipsResponseModel.fromJson(Map<String, dynamic> json) {
    return DailyTipsResponseModel(
      tempCelsius: (json['temp_celsius'] as num).toDouble(),
      humidity: json['humidity'] as int,
      condition: json['condition'] as String,
      tips: List<String>.from(json['tips'] ?? []),
      recommendedProducts:
          (json['recommended_products'] as List?)
              ?.map((p) => ProductModel.fromJson(p))
              .toList() ??
          [],
    );
  }
}
