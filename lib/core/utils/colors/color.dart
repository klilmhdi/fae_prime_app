import 'package:flutter/material.dart';

class AppColor {
  final ColorScheme colorScheme;

  AppColor({required this.colorScheme});

  // Light Theme
  factory AppColor.lightTheme() {
    return AppColor(
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: Colors.blue,
        onPrimary: Colors.white,
        primaryContainer: Colors.blue[100],
        onPrimaryContainer: Colors.white,
        secondary: Colors.green,
        onSecondary: Colors.black,
        secondaryContainer: Colors.green[100],
        onSecondaryContainer: Colors.white,
        tertiary: Colors.yellow,
        onTertiary: Colors.black,
        tertiaryContainer: Colors.yellow[100],
        onTertiaryContainer: Colors.black,
        error: Colors.red,
        onError: Colors.white,
        errorContainer: Colors.red[100],
        onErrorContainer: Colors.white,
        surface: Colors.white,
        onSurface: Colors.black,
        surfaceContainerHighest: Colors.grey[200],
        onSurfaceVariant: Colors.black,
        outline: Colors.grey,
        outlineVariant: Colors.black,
        shadow: Colors.grey[700],
        scrim: Colors.black.withValues(alpha: 0.5),
        inverseSurface: Colors.black,
        onInverseSurface: Colors.white,
        inversePrimary: Colors.blue,
        surfaceTint: Colors.blue[100],
      ),
    );
  }

  // Dark Theme
  factory AppColor.darkTheme() {
    return AppColor(
      colorScheme: ColorScheme(
        brightness: Brightness.dark,
        primary: Colors.blue,
        onPrimary: Colors.white,
        primaryContainer: Colors.blue[100],
        onPrimaryContainer: Colors.white,
        secondary: Colors.teal,
        onSecondary: Colors.white,
        secondaryContainer: Colors.teal[700],
        onSecondaryContainer: Colors.white,
        tertiary: Colors.amber,
        onTertiary: Color(0xFF040D12),
        tertiaryContainer: Colors.amber[700],
        onTertiaryContainer: Color(0xFF040D12),
        error: Colors.red,
        onError: Colors.white,
        errorContainer: Colors.red[700],
        onErrorContainer: Colors.white,
        surface: Color(0xFF040D12),
        onSurface: Colors.white,
        surfaceContainerHighest: Colors.grey[800],
        onSurfaceVariant: Colors.white,
        outline: Colors.grey,
        outlineVariant: Colors.white,
        shadow: Color(0xFF040D12),
        scrim: Color(0xFF040D12).withValues(alpha: 0.5),
        inverseSurface: Colors.white,
        onInverseSurface: Color(0xFF040D12),
        inversePrimary: Colors.blue,
        surfaceTint: Colors.deepOrange[700],
      ),
    );
  }

  static List<ColorScheme> availableColorSchemes = [
    AppColor.lightTheme().colorScheme,
    AppColor.darkTheme().colorScheme,
  ];

  // Color names
  static const String lightThemeColor = 'lightTheme';
  static const String darkThemeColor = 'darkTheme';

  static ColorScheme getColorSchemeByIndex(int index) {
    if (index >= 0 && index < availableColorSchemes.length) {
      return availableColorSchemes[index];
    }
    return availableColorSchemes[0];
  }

  static int getThemeIndex(ColorScheme colorScheme) => availableColorSchemes.indexOf(colorScheme);

  static List<String> themeNames = ['Light Theme', 'Dark Theme'];

  static String getThemeName(int index) {
    switch (index) {
      case 0:
        return 'Light Theme';
      case 1:
        return 'Dark Theme';
      default:
        return 'Unknown Theme';
    }
  }
}
