import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/code_entry_view.dart';

class VerifyEmailView extends StatelessWidget {
  final int userId;
  final String email;

  const VerifyEmailView({super.key, required this.userId, required this.email});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return CodeEntryView(
      title: s.verifyTitle,
      buttonText: s.btnVerify,
      hintText: s.verifyHint(email),
      onButtonPressed: (code) {
        context.read<AuthBloc>().add(
          VerifyEmailRequested(userId: userId, verificationCode: code),
        );
      },
      backRoute: 'sign-up',
      showResendButton: true,
      onResendPressed: () {
        context.read<AuthBloc>().add(
          ResendVerificationRequested(email: email),
        );
      },
    );
  }
}
