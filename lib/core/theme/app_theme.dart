import 'package:flutter/material.dart';

/// Ola-inspired light theme for Mani Cabs.
class AppTheme {
  // ── Ola-style Color Palette ──────────────────────────────────────────────
  static const Color primaryColor    = Color(0xFF009B4D); // Ola Green
  static const Color accentColor     = Color(0xFF009B4D); // Same green for accents
  static const Color backgroundColor = Color(0xFFF5F5F5); // Light warm grey (Ola bg)
  static const Color cardColor       = Color(0xFFFFFFFF); // Pure white cards
  static const Color surfaceColor    = Color(0xFFF0F0F0); // Input field background
  static const Color dividerColor    = Color(0xFFE8E8E8); // Subtle dividers
  static const Color textPrimaryColor   = Color(0xFF1A1A1A); // Near-black text
  static const Color textSecondaryColor = Color(0xFF757575); // Grey secondary text
  static const Color textHintColor      = Color(0xFFB0B0B0); // Hint/placeholder
  static const Color errorColor         = Color(0xFFD32F2F); // Red errors
  static const Color pickupDotColor     = Color(0xFF009B4D); // Green pickup dot
  static const Color dropoffDotColor    = Color(0xFFD32F2F); // Red dropoff dot
  static const Color lineColor          = Color(0xFFCCCCCC); // Connector line

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: backgroundColor,
      primaryColor: primaryColor,
      cardColor: cardColor,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: accentColor,
        surface: cardColor,
        error: errorColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: cardColor,
        foregroundColor: textPrimaryColor,
        elevation: 0,
        centerTitle: false,
      ),
      dividerTheme: const DividerThemeData(
        color: dividerColor,
        thickness: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        hintStyle: const TextStyle(color: textHintColor, fontSize: 14),
        labelStyle: const TextStyle(color: textSecondaryColor, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: textPrimaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        titleLarge: TextStyle(
          color: textPrimaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        titleMedium: TextStyle(
          color: textPrimaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
        bodyLarge: TextStyle(color: textPrimaryColor, fontSize: 15),
        bodyMedium: TextStyle(color: textSecondaryColor, fontSize: 13),
        labelLarge: TextStyle(
          color: textPrimaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor),
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  // Keep dark theme alias for any legacy references
  static ThemeData get darkTheme => lightTheme;
}
