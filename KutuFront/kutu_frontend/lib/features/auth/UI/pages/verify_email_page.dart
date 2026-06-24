import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/errors/error_localized.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/features/auth/UI/views/verify_email_view.dart';
import 'package:kutu_frontend/features/auth/UI/widgets/auth_background.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/splash_view.dart';

class VerifyEmailPage extends StatelessWidget {
  final int userId;
  final String email;

  const VerifyEmailPage({super.key, required this.userId, required this.email});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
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
          if (state is AuthVerificationResent) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    state.message == 'codeResentMessage'
                        ? s.codeResentMessage
                        : state.message,
                  ),
                  backgroundColor: Theme.of(context).colorScheme.onSurface,
                  duration: const Duration(seconds: 2),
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
                return VerifyEmailView(userId: userId, email: email);
              },
            ),
          ],
        ),
      ),
    );
  }
}
