import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';
import 'package:kutu_frontend/features/review/domain/repositories/reviews_repository.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/care/care_bloc.dart';
import 'package:kutu_frontend/features/schedule/UI/view/my_care_view.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';

class DailyRoutinePage extends StatelessWidget {
  const DailyRoutinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ReviewsBloc>(
          create: (context) =>
              ReviewsBloc(repository: GetIt.I<ReviewsRepository>())
                ..add(LoadMyReviewsEvent()),
        ),
        BlocProvider<CareBloc>.value(value: sl<CareBloc>()),
      ],
      child: BlocListener<LocaleCubit, Locale>(
        listener: (context, _) {
          context.read<CareBloc>().add(ClearCareCache());
          context.read<CareBloc>().add(LoadMyCareEvent());
          context.read<CareBloc>().add(const LoadDailyTipsEvent());
        },
        child: const DailyRoutineView(),
      ),
    );
  }
}
