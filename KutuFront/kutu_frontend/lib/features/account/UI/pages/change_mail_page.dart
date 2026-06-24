import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/account/UI/widgets/account_background.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/account/UI/views/change_email.dart';

class ChangeEmailPage extends StatelessWidget {
  final String? currentEmail;
  final AccountBloc accountBloc;

  const ChangeEmailPage({
    super.key,
    this.currentEmail,
    required this.accountBloc,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocProvider.value(
        value: accountBloc,
        child: Stack(
          children: [
            const AccountBackground(),
            ChangeEmailView(currentEmail: currentEmail),
          ],
        ),
      ),
    );
  }
}
