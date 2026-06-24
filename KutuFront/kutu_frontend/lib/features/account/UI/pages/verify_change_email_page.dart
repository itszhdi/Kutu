import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/account/UI/widgets/account_background.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/shared/widgets/code_entry_view.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class VerifyChangeEmailPage extends StatelessWidget {
  final int userId;
  final String email;
  final AccountBloc accountBloc;

  const VerifyChangeEmailPage({
    super.key,
    required this.userId,
    required this.email,
    required this.accountBloc,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSurface,
      body: Stack(
        children: [
          const AccountBackground(),
          BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
              }
              if (state is AuthVerificationResent) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Theme.of(context).colorScheme.onSurface,
                  ),
                );
              }
              if (state is AuthAuthenticated) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(s.emailVerifiedSuccess),
                    backgroundColor: Theme.of(context).colorScheme.onSurface,
                  ),
                );

                accountBloc.add(AccountDataFetched());
                context.goNamed('account');
              }
            },
            builder: (context, state) {
              if (state is AuthLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              return CodeEntryView(
                title: s.verifyNewEmailTitle,
                buttonText: s.confirmButton,
                hintText: s.verificationCodeSentHint(email),
                onButtonPressed: (code) {
                  context.read<AuthBloc>().add(
                    VerifyEmailRequested(
                      userId: userId,
                      verificationCode: code,
                    ),
                  );
                },
                backRoute: '',
                onBackPressed: () => context.pop(),
                showResendButton: true,
                onResendPressed: () {
                  context.read<AuthBloc>().add(
                    ResendVerificationRequested(email: email),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
