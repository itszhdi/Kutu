import 'package:flutter/material.dart';

class AccountBackground extends StatelessWidget {
  const AccountBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/account_bg.jpg',
      height: double.infinity,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
