import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9EFD9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7B452A),
        title: const Text('CupJoy', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Welcome to CupJoy!',
          style: TextStyle(
            color: Color(0xFF5A3426),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
