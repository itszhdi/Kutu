part of 'recommendation_bloc.dart';

// --- STATES ---
abstract class RecommendationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class RecommendationInitial extends RecommendationState {}

class RecommendationLoading extends RecommendationState {}

class RecommendationLoaded extends RecommendationState {
  final List<RecommendationStep> steps;
  final List<String> countries;

  RecommendationLoaded(this.steps, {this.countries = const []});

  @override
  List<Object?> get props => [steps, countries];
}

class RecommendationError extends RecommendationState {
  final String message;
  RecommendationError(this.message);

  @override
  List<Object?> get props => [message];
}

class RecommendationEmpty extends RecommendationState {}

class RecommendationSaving extends RecommendationState {}

class RecommendationSaveSuccess extends RecommendationState {}
