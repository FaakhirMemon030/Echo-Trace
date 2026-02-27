import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF0A0A0A);
  static const Color electricBlue = Color(0xFF00FFFF);
  static const Color phosphorGreen = Color(0xFF39FF14);
  static const Color sosRed = Color(0xFFFF3131);
  static const Color mutedGray = Color(0xFF424242);
  static const Color ghostWhite = Color(0xFFF5F5F5);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.electricBlue,
        secondary: AppColors.phosphorGreen,
        error: AppColors.sosRed,
        surface: AppColors.surface,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.spaceMono(
          color: AppColors.ghostWhite,
          fontWeight: FontWeight.bold,
          letterSpacing: 2.0,
        ),
        bodyLarge: GoogleFonts.inter(
          color: AppColors.ghostWhite,
        ),
        labelLarge: GoogleFonts.spaceMono(
          color: AppColors.electricBlue,
          fontWeight: FontWeight.w500,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.electricBlue,
          side: const BorderSide(color: AppColors.electricBlue, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          textStyle: GoogleFonts.spaceMono(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
