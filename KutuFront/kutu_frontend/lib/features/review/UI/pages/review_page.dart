import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/review/UI/view/full_review_view.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';

class AllReviewsPage extends StatelessWidget {
  final int cosmeticId;
  final List<ReviewEntity> initialReviews;

  const AllReviewsPage({
    super.key,
    required this.cosmeticId,
    required this.initialReviews,
  });

  @override
  Widget build(BuildContext context) {
    return AllReviewsView(
      cosmeticId: cosmeticId,
      initialReviews: initialReviews,
    );
  }
}