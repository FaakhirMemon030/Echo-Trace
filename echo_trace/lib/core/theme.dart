import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF0F041A); // Deeper Purple
  static const Color surface = Color(0xFF1A0B2E);
  static const Color mainPurple = Color(0xFF6A0DAD);
  static const Color neonYellow = Color(0xFFE1FF00); // Snap-Mesh Accent
  static const Color sosRed = Color(0xFFFF3131); // Utility color for alerts
  static const Color ghostWhite = Color(0xFFF5F5F5);
  static const Color mutedGray = Color(0xFF8E8E8E);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.neonYellow,
        secondary: AppColors.mainPurple,
        surface: AppColors.surface,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.outfit( // more modern/cinematic
          color: AppColors.ghostWhite,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
        bodyLarge: GoogleFonts.inter(
          color: AppColors.ghostWhite.withOpacity(0.9),
        ),
        labelLarge: GoogleFonts.spaceMono(
          color: AppColors.neonYellow,
          fontWeight: FontWeight.w500,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.neonYellow,
          foregroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
