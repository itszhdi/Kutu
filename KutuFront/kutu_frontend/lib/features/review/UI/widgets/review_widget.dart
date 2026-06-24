import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ReviewListItem extends StatelessWidget {
  final ReviewEntity review;
  final VoidCallback onTap;
  final bool isMyReview;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ReviewListItem({
    super.key,
    required this.review,
    required this.onTap,
    this.isMyReview = false,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewsBloc, ReviewsState>(
      builder: (context, state) {
        ReviewEntity currentReview = review;

        if (state is ReviewsLoaded) {
          try {
            currentReview = state.reviews.firstWhere((r) => r.id == review.id);
          } catch (_) {}
        }

        return GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentReview.userName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        if (isMyReview) ...[
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(
                                'product-detail',
                                extra: {'id': currentReview.cosmeticId},
                              );
                            },
                            child: Text(
                              (currentReview.cosmeticName != null &&
                                      currentReview.cosmeticName!
                                          .trim()
                                          .isNotEmpty)
                                  ? '${currentReview.cosmeticName}'
                                  : S.of(context).goToProductButton,
                              overflow: TextOverflow.clip,
                              style: TextStyle(
                                fontSize: 11,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  Row(
                    children: [
                      StarRating(rating: currentReview.rating, size: 14),
                      if (isMyReview) ...[
                        const SizedBox(width: 4),
                        PopupMenuButton<String>(
                          icon: Icon(
                            Icons.more_vert,
                            size: 20,
                            color: Theme.of(context).colorScheme.outline,
                          ),
                          onSelected: (value) {
                            if (value == 'edit') {
                              onEdit?.call();
                            } else if (value == 'delete') {
                              onDelete?.call();
                            }
                          },
                          itemBuilder: (BuildContext context) => [
                            PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.edit,
                                    size: 18,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    S.of(context).editButton,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.delete,
                                    size: 18,
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    S.of(context).deleteButton,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 8),

              if (currentReview.images.isNotEmpty) ...[
                SizedBox(
                  height: 70,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: currentReview.images.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          context.pushNamed(
                            'image-viewer',
                            extra: {
                              'images': currentReview.images,
                              'index': index,
                            },
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            currentReview.images[index],
                            key: ValueKey(
                              '${currentReview.id}_${currentReview.images.length}_$index',
                            ),
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 70,
                                height: 70,
                                color: Theme.of(context).colorScheme.outline,
                                child: const Icon(Icons.broken_image, size: 20),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
              ],

              Text(
                DateFormat(
                  'd MMMM y',
                  Localizations.localeOf(context).languageCode,
                ).format(currentReview.rawDate),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.outline,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                currentReview.text,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
            ],
          ),
        );
      },
    );
  }
}

class StarRating extends StatelessWidget {
  final int rating;
  final double size;
  const StarRating({super.key, required this.rating, required this.size});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          Icons.star,
          color: index < rating
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.outline,
          size: size,
        );
      }),
    );
  }
}
