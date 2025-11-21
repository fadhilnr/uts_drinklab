import 'package:flutter/material.dart';

class AppColors {
  static const Color oldCopper = Color(0xFF775537);
  static const Color butterYellow = Color(0xFFFBE29D);
  static const Color nebula = Color(0xFFC0DDDA);
  static const Color seashell = Color(0xFFF1F1F1);
  static const Color backgroundBeige = Color(0xFFF5E6D3);
  static const Color cardBeige = Color(0xFFE8D4B8);
  static const Color textDark = Color(0xFF2C1810);
  static const Color pink = Color(0xFFE91E63);
  static const Color accent = Color(0xFFFF6B9D);
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.oldCopper,
    scaffoldBackgroundColor: AppColors.backgroundBeige,
    fontFamily: 'Poppins',
    colorScheme: ColorScheme.light(
      primary: AppColors.oldCopper,
      secondary: AppColors.butterYellow,
      surface: AppColors.seashell,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundBeige,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.textDark),
      titleTextStyle: TextStyle(
        color: AppColors.textDark,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: AppColors.textDark,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: AppColors.textDark,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.seashell,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}