import 'dart:async';
import 'package:flutter/material.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Color _primaryColor = Color(0xFF0B7285);
  static const Color _secondaryColor = Color(0xFF5EEAD4);
  static const Color _surfaceColor = Color(0xFFFFFFFF);

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              _primaryColor,
              Color(0xFF155E75),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _surfaceColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 56,
                color: _primaryColor,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'E-Store',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: _surfaceColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Smart Choice - Better Life',
              style: TextStyle(
                fontSize: 14,
                color: _secondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}