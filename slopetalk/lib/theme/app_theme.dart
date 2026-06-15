import 'package:flutter/material.dart';

/// 슬로프톡의 다크 / 네온 컬러 팔레트.
class AppColors {
  static const background = Color(0xFF0B0D10);
  static const surface = Color(0xFF1A1D21);
  static const surfaceLight = Color(0xFF24282E);
  static const neonGreen = Color(0xFF39FF88);
  static const neonOrange = Color(0xFFFF7A1A);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFFAAB0B8);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.neonGreen,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.neonGreen,
        secondary: AppColors.neonOrange,
        surface: AppColors.surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.5,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.neonGreen,
        unselectedItemColor: AppColors.textSecondary,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      dialogTheme: const DialogThemeData(backgroundColor: AppColors.surface),
      iconTheme: const IconThemeData(color: Colors.white),
      dividerColor: AppColors.surfaceLight,
    );
  }
}
