import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {
  const AuthBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/auth_bg2.png',
      height: double.infinity,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
