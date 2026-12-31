import 'package:flutter/material.dart';

class AppTheme {
  static const Color accent = Color(0xFF00C9B7);

  static final ThemeData dark = _build(
    brightness: Brightness.dark,
    background: const Color(0xFF0E1116),
    card: const Color(0xFF161B22),
  );

  static final ThemeData light = _build(
    brightness: Brightness.light,
    background: const Color(0xFFF4F6F8),
    card: Colors.white,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color card,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
    ).copyWith(surface: background, surfaceContainer: card);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: card,
        indicatorColor: accent.withAlpha(60),
      ),
    );
  }
}
