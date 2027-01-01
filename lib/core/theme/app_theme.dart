import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.burgundy,
      brightness: Brightness.light,
      primary: AppColors.burgundy,
      secondary: AppColors.gold,
      surface: AppColors.white,
      error: AppColors.error,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.ivory,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        headlineLarge: GoogleFonts.lora(fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.cocoa),
        headlineMedium: GoogleFonts.lora(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.cocoa),
        titleLarge: GoogleFonts.lora(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.cocoa),
        titleMedium: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.cocoa),
        bodyLarge: GoogleFonts.inter(fontSize: 16, height: 1.55, color: AppColors.cocoa),
        bodyMedium: GoogleFonts.inter(fontSize: 14, height: 1.5, color: AppColors.cocoa),
        bodySmall: GoogleFonts.inter(fontSize: 12, color: AppColors.muted),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.burgundy,
        foregroundColor: AppColors.white,
        centerTitle: false,
        elevation: 0,
        titleTextStyle: GoogleFonts.lora(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.white),
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.burgundy,
          foregroundColor: AppColors.white,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.burgundy,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: AppColors.burgundy),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      dividerColor: AppColors.sand,
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.burgundy,
      brightness: Brightness.dark,
      primary: const Color(0xFFE6A7B5),
      secondary: AppColors.gold,
      surface: const Color(0xFF211B1C),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF171314),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
        headlineLarge: GoogleFonts.lora(fontSize: 30, fontWeight: FontWeight.w700),
        headlineMedium: GoogleFonts.lora(fontSize: 24, fontWeight: FontWeight.w700),
        titleLarge: GoogleFonts.lora(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF351923), foregroundColor: Colors.white),
      cardTheme: CardThemeData(
        color: const Color(0xFF292123),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
