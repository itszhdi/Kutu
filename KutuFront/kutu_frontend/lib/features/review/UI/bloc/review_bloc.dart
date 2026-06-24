import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_sort_type.dart';
import '../../domain/repositories/reviews_repository.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewSyncBus {
  static final ValueNotifier<int> updates = ValueNotifier(0);
  static void triggerUpdate() {
    updates.value++;
  }
}

class ReviewsBloc extends Bloc<ReviewsEvent, ReviewsState> {
  final ReviewsRepository repository;

  List<ReviewEntity> _allReviews = [];

  ReviewsBloc({required this.repository}) : super(ReviewsInitial()) {
    on<LoadReviewsEvent>((event, emit) async {
      emit(ReviewsLoading());
      try {
        final reviews = await repository.getReviews(event.cosmeticId);
        _allReviews = List.from(reviews);
        _allReviews.sort((a, b) => b.rawDate.compareTo(a.rawDate));

        emit(
          ReviewsLoaded(
            List.from(_allReviews),
            activeSort: ReviewSortType.newest,
          ),
        );
      } catch (e) {
        emit(ReviewsError("errLoadReviews"));
      }
    });

    on<SortReviewsEvent>((event, emit) {
      if (state is ReviewsLoaded) {
        switch (event.sortType) {
          case ReviewSortType.newest:
            _allReviews.sort((a, b) => b.rawDate.compareTo(a.rawDate));
            break;
          case ReviewSortType.oldest:
            _allReviews.sort((a, b) => a.rawDate.compareTo(b.rawDate));
            break;
          case ReviewSortType.highRating:
            _allReviews.sort((a, b) => b.rating.compareTo(a.rating));
            break;
          case ReviewSortType.lowRating:
            _allReviews.sort((a, b) => a.rating.compareTo(b.rating));
            break;
        }
        emit(ReviewsLoaded(List.from(_allReviews), activeSort: event.sortType));
      }
    });

    on<AddReviewEvent>((event, emit) async {
      emit(ReviewAdding());
      try {
        await repository.addReview(
          cosmeticId: event.cosmeticId,
          username: event.username,
          mark: event.mark,
          reviewText: event.reviewText,
          photos: event.photos,
        );
        emit(ReviewAddedSuccess());
        ReviewSyncBus.triggerUpdate();
      } catch (e) {
        emit(ReviewsError("errPostReview"));
      }
    });

    on<LoadMyReviewsEvent>((event, emit) async {
      emit(ReviewsLoading());
      try {
        final myReviews = await repository.getMyReviews();

        _allReviews = List.from(myReviews);
        _allReviews.sort((a, b) => b.rawDate.compareTo(a.rawDate));

        emit(
          ReviewsLoaded(
            List.from(_allReviews),
            activeSort: ReviewSortType.newest,
          ),
        );
      } catch (e) {
        emit(ReviewsError("errLoadReviews"));
      }
    });

    on<DeleteReviewEvent>((event, emit) async {
      if (state is ReviewsLoaded) {
        final currentSort = (state as ReviewsLoaded).activeSort;
        final previousReviews = List<ReviewEntity>.from(_allReviews);

        try {
          final updatedReviews = previousReviews
              .where((review) => review.id != event.reviewId)
              .toList();

          _allReviews = updatedReviews;

          emit(ReviewsLoaded(updatedReviews, activeSort: currentSort));

          await repository.deleteReview(event.reviewId);
          ReviewSyncBus.triggerUpdate();
        } catch (e) {
          _allReviews = previousReviews;
          emit(ReviewsError("Не удалось удалить отзыв"));
          emit(ReviewsLoaded(previousReviews, activeSort: currentSort));
        }
      }
    });

    on<UpdateReviewEvent>((event, emit) async {
      ReviewSortType currentSort = ReviewSortType.newest;
      if (state is ReviewsLoaded) {
        currentSort = (state as ReviewsLoaded).activeSort;
      }

      emit(ReviewAdding());

      try {
        final updatedReview = await repository.updateReview(
          reviewId: event.reviewId,
          mark: event.mark,
          reviewText: event.reviewText,
          photos: event.photos,
        );

        final index = _allReviews.indexWhere((r) => r.id == event.reviewId);
        if (index != -1) {
          _allReviews[index] = updatedReview;
        }

        emit(ReviewAddedSuccess());

        emit(ReviewsLoaded(List.from(_allReviews), activeSort: currentSort));

        ReviewSyncBus.triggerUpdate();
      } catch (e) {
        emit(ReviewsError("Не удалось обновить отзыв"));
        emit(ReviewsLoaded(List.from(_allReviews), activeSort: currentSort));
      }
    });
  }
}
