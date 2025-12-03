import 'package:flutter/material.dart';
import 'package:manaya/views/login_page.dart';

void main() {
  runApp(const MyApp());
}

// Définition de la palette de couleurs
class AppColors {
  static const Color darkPurple = Color(0xFF540863);
  static const Color mediumPurple = Color(0xFF92487A);
  static const Color softPink = Color(0xFFE49BA6);
  static const Color palePink = Color(0xFFFFD3D5);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Auth Demo',
      theme: ThemeData(
        primaryColor: AppColors.darkPurple,
        useMaterial3: true,
        // Personnalisation globale des champs de texte
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.palePink,
          hintStyle: TextStyle(color: AppColors.darkPurple.withOpacity(0.6)),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 20,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: AppColors.softPink, width: 2),
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}
