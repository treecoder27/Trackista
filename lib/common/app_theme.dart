import 'package:flutter/material.dart';

import '../common/color_extension.dart';

class AppThemes {
  static ThemeData get darkTheme {
    return ThemeData(
      fontFamily: 'Inter',
      brightness: Brightness.dark,
      scaffoldBackgroundColor: TColor.gray,
      colorScheme: ColorScheme.fromSeed(
        seedColor: TColor.primary,
        brightness: Brightness.dark,
        background: TColor.gray80,
        primary: TColor.primary,
        primaryContainer: TColor.gray60,
        secondary: TColor.secondary,
        surface: TColor.gray70,
      ),
      useMaterial3: false,
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      fontFamily: 'Inter',
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF5F5F8),
      colorScheme: ColorScheme.fromSeed(
        seedColor: TColor.primary,
        brightness: Brightness.light,
        background: Colors.white,
        primary: TColor.primary,
        primaryContainer: TColor.gray10,
        secondary: TColor.secondary,
        surface: Colors.white,
      ),
      useMaterial3: false,
    );
  }
}

class AppColors {
  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? TColor.gray
        : const Color(0xFFF5F5F8);
  }

  static Color cardBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? TColor.gray60.withOpacity(0.2)
        : Colors.white;
  }

  static Color headerBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? TColor.gray70.withOpacity(0.4)
        : Colors.white;
  }

  static Color primaryText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? TColor.white
        : TColor.gray;
  }

  static Color secondaryText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? TColor.gray30
        : TColor.gray50;
  }

  static Color mutedText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? TColor.gray40
        : TColor.gray60;
  }
}
