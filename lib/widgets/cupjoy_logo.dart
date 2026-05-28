import 'package:flutter/material.dart';

class CupJoyLogo extends StatelessWidget {
  const CupJoyLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/Coffe.png',
      width: 150,
      fit: BoxFit.contain,
    );
  }
}
