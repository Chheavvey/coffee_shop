import 'dart:async';
import 'package:coffee_app/utils/page_transition.dart' show buildSlideRoute;
import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool moveCoffee = false;
  bool showJoy = false;

  @override
  void initState() {
    super.initState();

    // Sau 1 giây: dời Coffee sang trái một chút
    Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        moveCoffee = true;
      });
    });

    // Sau 1.4 giây: hiện Joy
    Timer(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      setState(() {
        showJoy = true;
      });
    });

    // Sau 3.2 giây: chuyển màn
    Timer(const Duration(milliseconds: 3200), () {
      if (!mounted) return;

      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      // );
      Navigator.pushReplacement(
        context,
        buildSlideRoute(
          page: const OnboardingScreen(),
          direction: AxisDirection.left,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4DF),
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 320,
            height: 160,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Coffee
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  left: moveCoffee ? 35 : 85,
                  top: 18,
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 500),
                    scale: 1,
                    child: Image.asset(
                      'assets/images/Coffe.png',
                      width: 170,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Joy
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 550),
                  curve: Curves.easeOutBack,
                  left: 182,
                  top: 80,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 450),
                    opacity: showJoy ? 1 : 0,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 550),
                      curve: Curves.easeOutBack,
                      offset: showJoy ? Offset.zero : const Offset(0.25, 0.35),
                      child: Image.asset(
                        'assets/images/Joy.png',
                        width: 105,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
