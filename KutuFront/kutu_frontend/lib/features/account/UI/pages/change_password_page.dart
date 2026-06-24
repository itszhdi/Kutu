import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/account/UI/widgets/account_background.dart';
import '../bloc/account_bloc.dart';
import 'package:kutu_frontend/features/account/UI/views/change_password.dart';

class ChangePasswordPage extends StatelessWidget {
  final AccountBloc accountBloc;

  const ChangePasswordPage({super.key, required this.accountBloc});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocProvider.value(
        value: accountBloc,
        child: Stack(
          children: [const AccountBackground(), const ChangePasswordView()],
        ),
      ),
    );
  }
}
