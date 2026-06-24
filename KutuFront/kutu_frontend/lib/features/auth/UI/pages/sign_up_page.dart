import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/errors/error_localized.dart';
import 'package:kutu_frontend/features/auth/UI/views/sign_up_view.dart';
import 'package:kutu_frontend/features/auth/UI/widgets/auth_background.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/shared/widgets/splash_view.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(getLocalizedError(context, state.error)),
                  backgroundColor: Theme.of(context).colorScheme.onSurface,
                ),
              );
          }
        },
        child: Stack(
          children: [
            const AuthBackground(),
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state is AuthLoading) {
                  return const Center(child: AppLoadingScreen());
                }
                return const SignUpView();
              },
            ),
          ],
        ),
      ),
    );
  }
}
