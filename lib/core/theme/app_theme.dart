import 'package:flutter/material.dart';

class PawsyColors {
  static const ink = Color(0xFF243A35);
  static const forest = Color(0xFF24594B);
  static const leaf = Color(0xFF5C8A68);
  static const coral = Color(0xFFE98469);
  static const cream = Color(0xFFF8F6F0);
  static const paper = Color(0xFFFFFEFB);
  static const muted = Color(0xFF7A8781);
  static const line = Color(0xFFE9E8E1);
}

class PawsyPalette {
  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;
  static Color canvas(BuildContext context) => isDark(context)
      ? const Color(0xFF18231F)
      : PawsyColors.cream;
  static Color surface(BuildContext context) => isDark(context)
      ? const Color(0xFF263630)
      : PawsyColors.paper;
  static Color text(BuildContext context) => isDark(context)
      ? const Color(0xFFF1F4EF)
      : PawsyColors.ink;
  static Color accent(BuildContext context) => isDark(context)
      ? const Color(0xFFA9DDBB)
      : PawsyColors.forest;
  static Color action(BuildContext context) => isDark(context)
      ? const Color(0xFF397A5F)
      : PawsyColors.forest;
  static Color muted(BuildContext context) => isDark(context)
      ? const Color(0xFFB1BEB7)
      : PawsyColors.muted;
  static Color soft(BuildContext context) => isDark(context)
      ? const Color(0xFF34473F)
      : const Color(0xFFEAF0E9);
  static Color line(BuildContext context) => isDark(context)
      ? const Color(0xFF3C5148)
      : PawsyColors.line;
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: PawsyColors.cream,
    colorScheme: ColorScheme.fromSeed(
      seedColor: PawsyColors.forest,
      primary: PawsyColors.forest,
      secondary: PawsyColors.coral,
      surface: PawsyColors.paper,
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: PawsyColors.ink,
        fontSize: 28,
        height: 1.12,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.7,
      ),
      titleLarge: TextStyle(
        color: PawsyColors.ink,
        fontSize: 20,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
      ),
      titleMedium: TextStyle(
        color: PawsyColors.ink,
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
      bodyMedium: TextStyle(
        color: PawsyColors.muted,
        fontSize: 13,
        height: 1.45,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: PawsyColors.cream,
      foregroundColor: PawsyColors.ink,
      elevation: 0,
      centerTitle: false,
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF18231F),
    colorScheme: ColorScheme.fromSeed(
      seedColor: PawsyColors.leaf,
      brightness: Brightness.dark,
      surface: const Color(0xFF22312B),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF18231F),
      foregroundColor: Color(0xFFF3F1E9),
    ),
  );
}
