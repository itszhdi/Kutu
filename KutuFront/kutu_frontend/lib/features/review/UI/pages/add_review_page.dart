import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/UI/view/add_review_view.dart';

class AddReviewPage extends StatelessWidget {
  final int cosmeticId;

  const AddReviewPage({super.key, required this.cosmeticId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ReviewsBloc>(),
      child: AddReviewView(cosmeticId: cosmeticId),
    );
  }
}
