import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Verde do logo.
  static const Color seed = Color(0xFF369F5A);

  // Mesmas cores de fundo da splash nativa, pra não "piscar" na abertura.
  static const Color _lightBackground = Color(0xFFEBF7F0);
  static const Color _darkBackground = Color(0xFF1E252B);

  static ThemeData get light => _build(Brightness.light, _lightBackground);
  static ThemeData get dark => _build(Brightness.dark, _darkBackground);

  static ThemeData _build(Brightness brightness, Color background) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
