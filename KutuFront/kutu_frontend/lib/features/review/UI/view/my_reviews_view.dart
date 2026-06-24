import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/UI/widgets/delete_review_dialog.dart';
import 'package:kutu_frontend/features/review/UI/widgets/review_widget.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class MyReviewsPage extends StatelessWidget {
  const MyReviewsPage({super.key});

  void _showDeleteDialog(BuildContext context, int reviewId) {
    final reviewsBloc = context.read<ReviewsBloc>();

    showDialog(
      context: context,
      builder: (ctx) => DeleteReviewDialog(
        onConfirm: () {
          reviewsBloc.add(DeleteReviewEvent(reviewId));
        },
      ),
    );
  }

  void _editReview(BuildContext context, ReviewEntity review) {
    context.pushNamed(
      'edit-review',
      extra: {'review': review, 'bloc': context.read<ReviewsBloc>()},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: LayerAppBar(title: S.of(context).myReviewsTitle),
      body: BlocListener<ReviewsBloc, ReviewsState>(
        listener: (context, state) {
          if (state is ReviewsError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: BlocBuilder<ReviewsBloc, ReviewsState>(
          buildWhen: (previous, current) {
            if (current is ReviewAdding || current is ReviewAddedSuccess) {
              return false;
            }
            if (previous is ReviewsLoaded && current is ReviewsLoading) {
              return false;
            }
            return true;
          },
          builder: (context, state) {
            if (state is ReviewsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ReviewsLoaded) {
              final reviews = state.reviews;

              if (reviews.isEmpty) {
                return Center(child: Text(S.of(context).noReviewsYetPersonal));
              }

              return ListView.separated(
                padding: EdgeInsets.only(
                  top: 16,
                  left: 16,
                  right: 16,
                  bottom: 80 + MediaQuery.paddingOf(context).bottom,
                ),
                itemCount: reviews.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 32),
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return ReviewListItem(
                    review: review,
                    onTap: () {},
                    isMyReview: true,
                    onDelete: () => _showDeleteDialog(context, review.id),
                    onEdit: () => _editReview(context, review),
                  );
                },
              );
            }
            return SizedBox(height: 160);
          },
        ),
      ),
    );
  }
}
