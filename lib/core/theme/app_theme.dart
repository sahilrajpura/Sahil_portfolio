import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // The Figma design is heavily dark-themed. We'll force dark colors for this specific design, 
  // or just adapt the "dark" theme colors if we want to support light later.
  static bool get _isDark => true; // Always return true for this design's default look

  // ===== Figma Colors =====
  static const Color background = Color(0xFF1E1E24); 
  static const Color accent = Color(0xFFFD6F00); // The bright orange from Figma
  
  static Color get skyTop => background;
  static Color get skyBottom => const Color(0xFF151515); // Slightly darker for gradient if needed

  // ===== Text color =====
  static Color get primaryText => Colors.white;
  static Color get secondaryText => const Color(0xFFAAAAAA);
  static Color get mutedText => const Color(0xFF777777);

  // ===== Glass color =====
  static Color get glassColor => Colors.white.withOpacity(0.05);
  static Color get glassBorder => Colors.white.withOpacity(0.1);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.black,
      Color(0xFF2A1000), // Deep dark orange for the gradient effect
    ],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFD6F00),
      Color(0xFFFF9D42),
    ],
  );

  // ===== Shadow =====
  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.5),
      blurRadius: 30,
      offset: const Offset(0, 15),
    ),
  ];

  // ===== Shared Typography =====
  static TextTheme _buildTextTheme(Color color) {
    return GoogleFonts.poppinsTextTheme(const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      headlineMedium: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyLarge: TextStyle(fontSize: 16, height: 1.6, color: Color(0xFFAAAAAA)),
      bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF777777)),
    ));
  }

  // ===== LIGHT THEME (Fallback) =====
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark, // We force dark brightness for this specific Figma design
    scaffoldBackgroundColor: Colors.transparent,
    primaryColor: accent,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: accent,
      background: background,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: Colors.white,
    ),
    textTheme: _buildTextTheme(Colors.white),
  );

  // ===== DARK THEME =====
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.transparent,
    primaryColor: accent,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: accent,
      background: background,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: Colors.white,
    ),
    textTheme: _buildTextTheme(Colors.white),
  );
}
