import 'package:flutter/material.dart';

class AppTheme {
  // Exact Obsidian Black & Neon Lime Cyber Palette from user's Dribbble screenshot
  static const Color background = Color(0xFF0C0D0E); // Deep Obsidian Canvas
  static const Color surface = Color(0xFF161719); // Matte Card Charcoal
  static const Color surfaceMuted = Color(0xFF1F2024); // Search bar & input fill
  static const Color surfaceBorder = Color(0xFF26282D); // Subtle hairline border
  
  // Neon Cyber Lime Accent
  static const Color primary = Color(0xFFD4FB34); // Electric Neon Lime
  static const Color primaryDark = Color(0xFFB5DA16);
  static const Color primaryMuted = Color(0xFF232B10);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFD4FB34), Color(0xFFA5CF00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Accent Colors for Metrics
  static const Color accentGreen = Color(0xFFD4FB34); // Matches screenshot
  static const Color accentCoral = Color(0xFFF43F5E);
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color accentPurple = Color(0xFF8B5CF6);
  static const Color accentBlue = Color(0xFF38BDF8);
  static const Color accentOrange = Color(0xFFFB923C);
  static const Color accentRed = Color(0xFFEF4444);

  // Typography Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8E9297);
  static const Color textTertiary = Color(0xFF585B62);

  // Shadows
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.35),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  static List<BoxShadow> get buttonShadow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.25),
          blurRadius: 14,
          offset: const Offset(0, 4),
        ),
      ];

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        surface: surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
