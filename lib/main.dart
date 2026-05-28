// import 'package:coffee_app/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
// import 'screens/screen.dart';

void main() {
  runApp(const CoffeeApp());
}

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CupJoy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Arial', useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}
