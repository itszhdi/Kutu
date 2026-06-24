part of 'review_bloc.dart';

abstract class ReviewsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadReviewsEvent extends ReviewsEvent {
  final int cosmeticId;
  LoadReviewsEvent(this.cosmeticId);
}

class AddReviewEvent extends ReviewsEvent {
  final int cosmeticId;
  final String username;
  final int mark;
  final String reviewText;
  final List<File> photos;

  AddReviewEvent({
    required this.cosmeticId,
    required this.username,
    required this.mark,
    required this.reviewText,
    required this.photos,
  });
}

class SortReviewsEvent extends ReviewsEvent {
  final ReviewSortType sortType;
  SortReviewsEvent(this.sortType);
}

class LoadMyReviewsEvent extends ReviewsEvent {}

class DeleteReviewEvent extends ReviewsEvent {
  final int reviewId;
  DeleteReviewEvent(this.reviewId);
}

class UpdateReviewEvent extends ReviewsEvent {
  final int reviewId;
  final int mark;
  final String reviewText;
  final List<File>? photos;

  UpdateReviewEvent({
    required this.reviewId,
    required this.mark,
    required this.reviewText,
    this.photos,
  });
}
