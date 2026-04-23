import 'package:flutter/material.dart';

/// Tema minimalista e imersivo para leitura prolongada.
/// Inspirado em livros antigos e diários: fundo escuro, texto cinza-claro,
/// com serifadas para títulos (evocando tipografia de livros) e sans-serif
/// para corpo (legibilidade digital).
class AppTheme {
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color primary = Color(0xFF8B0000); // Vermelho sangue escuro
  static const Color secondary = Color(0xFF2C2C2C);
  static const Color textPrimary = Color(0xFFE0E0E0);
  static const Color textSecondary = Color(0xFF9E9E9E);
  static const Color accent = Color(0xFFB71C1C);

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: accent,
      surface: surface,
      onSurface: textPrimary,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Merriweather',
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: textPrimary,
        height: 1.3,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Merriweather',
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        height: 1.3,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        color: textPrimary,
        height: 1.6,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        color: textSecondary,
        height: 1.5,
      ),
    ),
  cardTheme: CardThemeData(
  color: surface,
  elevation: 0,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8),
    side: const BorderSide(color: secondary),
  ),
),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Merriweather',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: secondary,
      thickness: 1,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: secondary,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.all(16),
      hintStyle: const TextStyle(color: textSecondary),
    ),
  );
}