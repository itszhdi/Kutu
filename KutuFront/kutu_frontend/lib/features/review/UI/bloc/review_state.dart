part of 'review_bloc.dart';

abstract class ReviewsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReviewsInitial extends ReviewsState {}

class ReviewsLoading extends ReviewsState {}

class ReviewsLoaded extends ReviewsState {
  final List<ReviewEntity> reviews;
  final ReviewSortType activeSort;

  ReviewsLoaded(this.reviews, {this.activeSort = ReviewSortType.newest});

  @override
  List<Object?> get props => [reviews, activeSort];
}

class ReviewsError extends ReviewsState {
  final String message;
  ReviewsError(this.message);
}

class ReviewAdding extends ReviewsState {}

class ReviewAddedSuccess extends ReviewsState {}
