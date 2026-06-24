import 'package:flutter/material.dart';
import 'package:kutu_frontend/features/auth/UI/views/sign_in_view.dart';
import 'package:kutu_frontend/features/auth/UI/widgets/auth_background.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [const AuthBackground(), const SignInView()]),
    );
  }
}
