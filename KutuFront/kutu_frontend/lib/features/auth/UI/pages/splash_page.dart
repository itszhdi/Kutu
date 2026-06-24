import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/shared/widgets/splash_view.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  void _checkAuth() {
    final authBloc = context.read<AuthBloc>();
    final state = authBloc.state;

    if (state is! AuthAuthenticated) {
      authBloc.add(CheckAuthStatusRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return const AppLoadingScreen();
  }
}
