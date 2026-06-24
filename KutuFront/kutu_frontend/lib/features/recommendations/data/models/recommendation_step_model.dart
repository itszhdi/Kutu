import 'package:kutu_frontend/features/product/data/models/product_model.dart';
import 'package:kutu_frontend/features/recommendations/domain/entities/recommendation_step.dart';

class RecommendationStepModel extends RecommendationStep {
  const RecommendationStepModel({
    required super.stepNumber,
    required super.categoryName,
    required super.products,
  });

  factory RecommendationStepModel.fromJson(Map<String, dynamic> json) {
    return RecommendationStepModel(
      stepNumber: json['step_number'] as int,
      categoryName: json['category_name'] as String,
      products: (json['products'] as List)
          .map((item) => ProductModel.fromJson(item))
          .toList(),
    );
  }
}
