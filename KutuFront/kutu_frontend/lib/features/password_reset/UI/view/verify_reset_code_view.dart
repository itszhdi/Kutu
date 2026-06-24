import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/password_reset/UI/bloc/password_reset_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/code_entry_view.dart';

class VerifyResetCodeView extends StatelessWidget {
  final String email;

  const VerifyResetCodeView({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return BlocListener<PasswordResetBloc, PasswordResetState>(
      listener: (context, state) {
        if (state is PasswordResetCodeVerifiedSuccess) {
          context.pushNamed('new-password');
        } else if (state is PasswordResetFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        } else if (state is PasswordResetEmailSentSuccess) {
          // Код повторно отправлен
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(S.of(context).codeResentToEmail),
                backgroundColor: Theme.of(context).colorScheme.onSurface,
                duration: const Duration(seconds: 2),
              ),
            );
        }
      },
      child: CodeEntryView(
        title: S.of(context).enterCodeTitle,
        buttonText: S.of(context).confirmButton,
        hintText: S.of(context).resetCodeSentTo(email),
        onButtonPressed: (code) {
          context.read<PasswordResetBloc>().add(
            PasswordResetCodeVerified(email: email, code: code),
          );
        },
        backRoute: 'reset-password',
        showResendButton: true,
        onResendPressed: () {
          context.read<PasswordResetBloc>().add(
            PasswordResetRequested(email: email),
          );
        },
      ),
    );
  }
}
