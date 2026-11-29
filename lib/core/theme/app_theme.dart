import 'package:flutter/material.dart';

class AppTheme {
  // Fresh, energetic Dribbble-inspired Light Theme Palette
  static const Color primary = Color(0xFF2563EB); // Vibrant Royal Cobalt
  static const Color primaryLight = Color(0xFFEFF6FF);
  static const Color background = Color(0xFFF8FAFC); // Clean Off-White canvas
  static const Color surface = Color(0xFFFFFFFF); // Pure White cards
  static const Color surfaceLight = Color(0xFFF1F5F9); // Light Slate container
  static const Color surfaceBorder = Color(0xFFE2E8F0); // Subtle Slate border
  static const Color textPrimary = Color(0xFF0F172A); // Deep Charcoal
  static const Color textSecondary = Color(0xFF64748B); // Slate Muted
  
  static const Color accentRed = Color(0xFFEF4444); // Protein / Calorie Red
  static const Color accentBlue = Color(0xFF0284C7); // Water / Carbs Blue
  static const Color accentOrange = Color(0xFFF59E0B); // Fats / Energy Amber
  static const Color accentGreen = Color(0xFF10B981); // Success Green

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: accentGreen,
        surface: surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: surfaceBorder, width: 1),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 4,
      ),
    );
  }
}
