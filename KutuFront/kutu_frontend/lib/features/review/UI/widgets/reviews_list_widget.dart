import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/UI/widgets/review_widget.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ProductReviewsSection extends StatelessWidget {
  final int cosmeticId;

  const ProductReviewsSection({super.key, required this.cosmeticId});

  String _getLocalizedError(String errorKey, S s) {
    if (errorKey == 'errLoadReviews') return s.errLoadReviews;
    return errorKey;
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocBuilder<ReviewsBloc, ReviewsState>(
      builder: (context, state) {
        if (state is ReviewsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ReviewsError) {
          return Center(child: Text(_getLocalizedError(state.message, s)));
        }
        if (state is ReviewsLoaded) {
          final reviews = state.reviews;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.reviewsTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              if (reviews.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Text(s.noReviewsYet),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: () => _navigateToAddReview(context),
                          style: TextButton.styleFrom(
                            foregroundColor:
                                Theme.of(context).colorScheme.onSurface,
                            textStyle:
                                const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          icon: const Icon(Icons.add, size: 20),
                          label: Text(s.btnAddReview),
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                _RatingSummaryBlock(reviews: reviews, s: s),
                const SizedBox(height: 24),

                Center(
                  child: TextButton.icon(
                    onPressed: () => _navigateToAddReview(context),
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                      textStyle: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    icon: const Icon(Icons.add, size: 20),
                    label: Text(s.btnAddReview),
                  ),
                ),

                const SizedBox(height: 16),

                ReviewListItem(review: reviews.first, onTap: () {}),

                if (reviews.isNotEmpty)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        context.pushNamed(
                          'product-reviews',
                          extra: {
                            'cosmeticId': cosmeticId,
                            'reviews': reviews,
                            'bloc': context.read<ReviewsBloc>(),
                          },
                        );
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        foregroundColor: Theme.of(
                          context,
                        ).colorScheme.onSurface,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            s.btnAllReviews,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_ios_outlined,
                            size: 10,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  void _navigateToAddReview(BuildContext context) {
    context.pushNamed('add-review', extra: cosmeticId).then((_) {
      if (context.mounted) {
        context.read<ReviewsBloc>().add(LoadReviewsEvent(cosmeticId));
      }
    });
  }
}

class _RatingSummaryBlock extends StatelessWidget {
  final List<ReviewEntity> reviews;
  final S s;

  const _RatingSummaryBlock({required this.reviews, required this.s});

  @override
  Widget build(BuildContext context) {
    double average = 0;
    if (reviews.isNotEmpty) {
      final sum = reviews.fold(0, (prev, element) => prev + element.rating);
      average = sum / reviews.length;
    }

    final distribution = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    for (var r in reviews) {
      if (distribution.containsKey(r.rating)) {
        distribution[r.rating] = distribution[r.rating]! + 1;
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              average.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
            const SizedBox(height: 4),
            StarRating(rating: average.round(), size: 18),
            const SizedBox(height: 4),
            Text(
              s.ratingsCount(reviews.length),
              style: TextStyle(
                color: Theme.of(context).colorScheme.outline,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            children: [
              for (int i = 5; i >= 1; i--)
                _RatingBarRow(
                  star: i,
                  percent: reviews.isEmpty
                      ? 0
                      : (distribution[i]! / reviews.length),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RatingBarRow extends StatelessWidget {
  final int star;
  final double percent;

  const _RatingBarRow({required this.star, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          SizedBox(
            width: 15,
            child: Text(
              "$star ★",
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: percent,
              backgroundColor: Theme.of(context).colorScheme.outline,
              color: Theme.of(context).colorScheme.onSurface,
              minHeight: 2,
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 30,
            child: Text(
              "${(percent * 100).toInt()}%",
              textAlign: TextAlign.end,
              style: TextStyle(
                color: Theme.of(context).colorScheme.outline,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
