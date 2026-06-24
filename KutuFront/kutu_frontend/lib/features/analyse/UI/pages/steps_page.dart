import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/account/UI/widgets/account_background.dart';
import 'package:kutu_frontend/features/analyse/UI/view/steps_view.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';

class SkinAnalysisIntroPage extends StatelessWidget {
  const SkinAnalysisIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AccountBackground(),
          SkinAnalysisIntroView(
            onStartPressed: () => context.pushNamed('choose-age'),

            onBackPressed: () {
              context.read<AuthBloc>().add(LogoutRequested());
            },

            onLoginPressed: () {
              context.read<AuthBloc>().add(LogoutRequested());
            },
          ),
        ],
      ),
    );
  }
}
