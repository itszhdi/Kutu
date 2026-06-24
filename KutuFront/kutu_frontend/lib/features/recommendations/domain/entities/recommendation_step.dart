import 'package:equatable/equatable.dart';
import 'package:kutu_frontend/features/product/domain/entities/product.dart';

class RecommendationStep extends Equatable {
  final int stepNumber;
  final String categoryName;
  final List<Product> products;

  const RecommendationStep({
    required this.stepNumber,
    required this.categoryName,
    required this.products,
  });

  @override
  List<Object?> get props => [stepNumber, categoryName, products];
}
