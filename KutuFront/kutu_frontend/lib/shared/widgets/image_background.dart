import 'package:flutter/material.dart';

class ImageBackground extends StatelessWidget {
  final bool isFlipped;

  const ImageBackground({Key? key, this.isFlipped = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RotatedBox(
      quarterTurns: isFlipped ? 2 : 0,
      child: Image.asset(
        'assets/images/auth_bg.png',
        height: double.infinity,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
