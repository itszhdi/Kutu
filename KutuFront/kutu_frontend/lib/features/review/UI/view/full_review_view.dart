import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/UI/widgets/review_widget.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_sort_type.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class AllReviewsView extends StatelessWidget {
  final int cosmeticId;
  final List<ReviewEntity> initialReviews;

  const AllReviewsView({
    super.key,
    required this.cosmeticId,
    required this.initialReviews,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: LayerAppBar(title: s.allReviewsTitle),
      body: BlocBuilder<ReviewsBloc, ReviewsState>(
        builder: (context, state) {
          final reviews = (state is ReviewsLoaded)
              ? state.reviews
              : initialReviews;
          final activeSort = (state is ReviewsLoaded)
              ? state.activeSort
              : ReviewSortType.newest;

          return Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    _buildFilterChip(
                      context,
                      s.sortNewest,
                      ReviewSortType.newest,
                      activeSort,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      context,
                      s.sortOldest,
                      ReviewSortType.oldest,
                      activeSort,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      context,
                      s.sortHighRating,
                      ReviewSortType.highRating,
                      activeSort,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      context,
                      s.sortLowRating,
                      ReviewSortType.lowRating,
                      activeSort,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      s.reviewsCount(reviews.length),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  itemCount: reviews.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 40),
                  itemBuilder: (context, index) {
                    final review = reviews[index];
                    return ReviewListItem(review: review, onTap: () {});
                  },
                ),
              ),
              const SizedBox(height: 60),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    String label,
    ReviewSortType type,
    ReviewSortType currentType,
  ) {
    final isSelected = type == currentType;

    return GestureDetector(
      onTap: () {
        if (!isSelected) {
          context.read<ReviewsBloc>().add(SortReviewsEvent(type));
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? null
              : Border.all(
                  color: Theme.of(context).colorScheme.outline,
                  width: 1,
                ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? Theme.of(context).colorScheme.surface
                : Theme.of(context).colorScheme.onSurface,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
