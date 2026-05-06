import 'package:flutter/material.dart';

class AppTheme {
  // Color Palette
  static const Color black = Color(0xFF0A0A0A);
  static const Color darkGrey = Color(0xFF1A1A1A);
  static const Color mediumGrey = Color(0xFF2C2C2C);
  static const Color lightGrey = Color(0xFF9E9E9E);
  static const Color offWhite = Color(0xFFF5F5F0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color accent = Color(0xFFE8D5A3); // warm gold accent
  static const Color accentDark = Color(0xFFB8A47A);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: black,
      colorScheme: const ColorScheme.dark(
        primary: white,
        secondary: accent,
        surface: darkGrey,
        onPrimary: black,
        onSecondary: black,
        onSurface: white,
      ),
      fontFamily: 'serif', // use system serif; swap with Google Fonts
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: white),
        titleTextStyle: TextStyle(
          color: white,
          fontSize: 14,
          fontWeight: FontWeight.w300,
          letterSpacing: 4,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: white,
          foregroundColor: black,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 3,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: mediumGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: white, width: 1),
        ),
        hintStyle: const TextStyle(color: lightGrey, fontSize: 14),
        labelStyle: const TextStyle(color: lightGrey, fontSize: 12, letterSpacing: 1.5),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
    );
  }
}