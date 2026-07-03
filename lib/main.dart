import 'package:flutter/material.dart';

import 'app/app_theme.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const SalonQueenApp());
}

class SalonQueenApp extends StatelessWidget {
  const SalonQueenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SalonQueen Web',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}