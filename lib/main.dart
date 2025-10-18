import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const KibouApp());
}

class KibouApp extends StatelessWidget {
  const KibouApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kibou Coffee',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4226),
          primary: const Color(0xFF6B4226),
          secondary: const Color(0xFFBFAE98),
          tertiary: const Color(0xFF4F7942),
          background: const Color(0xFFF7F2E7),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F2E7),
        fontFamily: 'PlaywriteUSModern',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6B4226),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
      ),
      home: const LoginPage(),
    );
  }
}
