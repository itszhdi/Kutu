import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/features/analyse/UI/view/choose_skin_type_view.dart';

class SkinTypeSelectionPage extends StatelessWidget {
  const SkinTypeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: BlocProvider(
        create: (context) =>
            sl<AnalyseBloc>()..add(GetSkinTypesEvent(lang: 'ru')),
        child: Stack(
          children: [
            BlocListener<AnalyseBloc, AnalyseState>(
              listener: (context, state) {
                if (state is AnalyseSuccess) {
                  context.pushNamed('skin-details');
                } else if (state is AnalyseFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              child: const SkinTypeSelectionView(),
            ),
          ],
        ),
      ),
    );
  }
}
