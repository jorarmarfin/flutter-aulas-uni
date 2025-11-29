import 'package:flutter/material.dart';

class AppColors {
  static const Color uniVino = Color(0xFF7A1810);
  static const Color uniVinoClaro = Color(0xFFB33C3C);
  static const Color uniBoton = Color(0xFF8B1C13);
  static const Color uniTexto = Color(0xFF333333);
  static const Color uniFondo = Color(0xFFFFFFFF);
  static const Color uniClaro = Color(0xFFF5F0EC);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.uniVino,
        primary: AppColors.uniVino,
        secondary: AppColors.uniVinoClaro,
        surface: AppColors.uniFondo,
      ),
      scaffoldBackgroundColor: AppColors.uniClaro,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.uniVino,
        foregroundColor: AppColors.uniFondo,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.uniFondo,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.uniVino.withValues(alpha: 0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.uniVino.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.uniVino, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.uniBoton,
          foregroundColor: AppColors.uniFondo,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: AppColors.uniTexto),
        displayMedium: TextStyle(color: AppColors.uniTexto),
        displaySmall: TextStyle(color: AppColors.uniTexto),
        headlineMedium: TextStyle(color: AppColors.uniTexto),
        headlineSmall: TextStyle(color: AppColors.uniTexto),
        titleLarge: TextStyle(color: AppColors.uniTexto),
        bodyLarge: TextStyle(color: AppColors.uniTexto),
        bodyMedium: TextStyle(color: AppColors.uniTexto),
      ),
    );
  }
}
