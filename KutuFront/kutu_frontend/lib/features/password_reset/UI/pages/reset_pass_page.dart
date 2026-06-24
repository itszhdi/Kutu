import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/password_reset/UI/bloc/password_reset_bloc_provider.dart';
import 'package:kutu_frontend/features/password_reset/UI/view/reset_pass_view.dart';
import 'package:kutu_frontend/shared/widgets/image_background.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocProvider.value(
        value: passwordResetBlocInstance,
        child: Stack(
          children: [
            ImageBackground(),
            const ResetPasswordView(),
          ],
        ),
      ),
    );
  }
}
