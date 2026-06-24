import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/account/UI/widgets/account_background.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/features/analyse/UI/view/choose_age_view.dart';

class AgeSelectionPage extends StatelessWidget {
  const AgeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => sl<AnalyseBloc>(),
        child: Stack(
          children: [
            const AccountBackground(),
            BlocListener<AnalyseBloc, AnalyseState>(
              listener: (context, state) {
                if (state is AnalyseSuccess) {
                  context.goNamed('choose-sex');
                } else if (state is AnalyseFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              child: const AgeSelectionView(),
            ),
          ],
        ),
      ),
    );
  }
}
