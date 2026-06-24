import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/password_reset/UI/bloc/password_reset_bloc_provider.dart';
import 'package:kutu_frontend/features/password_reset/UI/view/verify_reset_code_view.dart';
import 'package:kutu_frontend/shared/widgets/image_background.dart';

class VerifyResetCodePage extends StatelessWidget {
  final String email;

  const VerifyResetCodePage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocProvider.value(
        value: passwordResetBlocInstance,
        child: Stack(
          children: [
            ImageBackground(),
            VerifyResetCodeView(email: email),
          ],
        ),
      ),
    );
  }
}
