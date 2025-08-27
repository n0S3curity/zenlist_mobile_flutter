import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFF4F6C5B);
  static const bg = Color(0xFFF7F8F5);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary, background: bg),
    scaffoldBackgroundColor: bg,
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
