import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/recommendations/UI/bloc/recommendation_bloc.dart';
import 'package:kutu_frontend/features/recommendations/UI/view/recommendations_view.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';

class RecommendationsPage extends StatelessWidget {
  const RecommendationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<RecommendationBloc>()..add(FetchRecommendationsEvent()),
      child: BlocListener<LocaleCubit, Locale>(
        listener: (context, _) {
          context.read<RecommendationBloc>()
            ..add(ClearRecommendationCacheEvent())
            ..add(FetchRecommendationsEvent());
        },
        child: const RecommendationsView(),
      ),
    );
  }
}
