import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/domain/entities/review_entity.dart';
import 'package:kutu_frontend/features/review/UI/view/edit_review_view.dart';

class EditReviewPage extends StatelessWidget {
  final ReviewEntity review;

  const EditReviewPage({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ReviewsBloc>(),
      child: EditReviewView(review: review),
    );
  }
}
