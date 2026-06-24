part of 'recommendation_bloc.dart';

// --- EVENTS ---
abstract class RecommendationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchRecommendationsEvent extends RecommendationEvent {
  final String? brandCountry;
  final String? sortBy;

  FetchRecommendationsEvent({this.brandCountry, this.sortBy});

  @override
  List<Object?> get props => [brandCountry, sortBy];
}

class GenerateRecommendationsEvent extends RecommendationEvent {}

class ClearRecommendationCacheEvent extends RecommendationEvent {}

class SaveCarePlanEvent extends RecommendationEvent {
  final Map<int, Set<String>> selectedProducts;
  final Map<String, Product> productById;

  SaveCarePlanEvent(this.selectedProducts, this.productById);

  @override
  List<Object?> get props => [selectedProducts, productById];
}
