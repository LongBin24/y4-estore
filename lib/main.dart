import 'package:flutter/material.dart';

import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const EStoreCustomerApp());
}

class EStoreCustomerApp extends StatelessWidget {
  const EStoreCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Store Customer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B7285)),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
      ),
      home: const SplashScreen(),
    );
  }
}
