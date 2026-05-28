import 'package:flutter/material.dart';

class CupJoyLogo extends StatelessWidget {
  const CupJoyLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        children: [
          TextSpan(
            text: 'C',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5A3426),
              fontStyle: FontStyle.italic,
            ),
          ),
          TextSpan(
            text: 'offee\n',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5A3426),
              fontStyle: FontStyle.italic,
            ),
          ),
          TextSpan(
            text: '      Joy',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5A3426),
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
