import 'package:flutter/material.dart';

class AppTheme {
  static const Color accent = Color(0xFF00C9B7);
  static const Color background = Color(0xFF0E1116);
  static const Color card = Color(0xFF161B22);

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: accent,
      brightness: Brightness.dark,
    ),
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
