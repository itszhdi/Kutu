import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/account/UI/widgets/account_background.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/account/UI/views/change_data.dart';

class ChangePersonalInfoPage extends StatelessWidget {
  final AccountBloc accountBloc;
  final String? name;
  final String? gender;

  const ChangePersonalInfoPage({
    super.key,
    required this.accountBloc,
    this.name,
    this.gender,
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
            ChangePersonalInfoView(initialName: name, initialGender: gender),
          ],
        ),
      ),
    );
  }
}
