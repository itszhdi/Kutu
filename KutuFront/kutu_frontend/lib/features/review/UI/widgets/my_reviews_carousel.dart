import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class MyReviewsCarouselWidget extends StatefulWidget {
  const MyReviewsCarouselWidget({super.key});

  @override
  State<MyReviewsCarouselWidget> createState() =>
      _MyReviewsCarouselWidgetState();
}

class _MyReviewsCarouselWidgetState extends State<MyReviewsCarouselWidget> {
  @override
  void initState() {
    super.initState();
    context.read<ReviewsBloc>().add(LoadMyReviewsEvent());
    ReviewSyncBus.updates.addListener(_onReviewChanged);
  }

  @override
  void dispose() {
    ReviewSyncBus.updates.removeListener(_onReviewChanged);
    super.dispose();
  }

  void _onReviewChanged() {
    if (mounted) {
      context.read<ReviewsBloc>().add(LoadMyReviewsEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewsBloc, ReviewsState>(
      buildWhen: (previous, current) {
        return current is ReviewsLoaded || current is ReviewsInitial;
      },
      builder: (context, state) {
        if (state is! ReviewsLoaded || state.reviews.isEmpty) {
          return const SizedBox.shrink();
        }

        final displayReviews = state.reviews.take(3).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    S.of(context).myReviewsTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  InkWell(
                    onTap: () => context.pushNamed('my-reviews'),
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8.0,
                        top: 4.0,
                        bottom: 4.0,
                      ),
                      child: Row(
                        children: [
                          Text(S.of(context).viewButton, style: TextStyle(fontSize: 14)),
                          SizedBox(width: 4),
                          Icon(
                            Icons.chevron_right,
                            size: 20,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: displayReviews.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 280,
                    child: _MyReviewCard(review: displayReviews[index]),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MyReviewCard extends StatelessWidget {
  final ReviewEntity review;

  const _MyReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.surface),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat(
                  'd MMMM y',
                  Localizations.localeOf(context).languageCode,
                ).format(review.rawDate),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.outline,
                  fontSize: 12,
                ),
              ),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    Icons.star,
                    color: index < review.rating
                        ? Theme.of(context).colorScheme.onSurface
                        : Theme.of(context).colorScheme.outline,
                    size: 14,
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              review.text,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, height: 1.4),
            ),
          ),
          if (review.images.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.image,
                  size: 14,
                  color: Theme.of(context).colorScheme.outline,
                ),
                const SizedBox(width: 4),
                Text(
                  S.of(context).photoCount(review.images.length),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.outline,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
