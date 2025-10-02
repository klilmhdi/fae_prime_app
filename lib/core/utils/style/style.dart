import 'package:fae_prime_app/core/utils/strings/strings.dart';
import 'package:flutter/material.dart';

import '../colors/color.dart';

class AppStyle {
  final int themeIndex;

  AppStyle({this.themeIndex = 0});

  ThemeData get currentTheme {
    if (themeIndex >= 0 && themeIndex < AppColor.availableColorSchemes.length) {
      /// Change it as I prefer
      return ThemeData(
        fontFamily: AppStrings.primaryFont,
        colorScheme: AppColor.availableColorSchemes[themeIndex],
        scaffoldBackgroundColor: AppColor.availableColorSchemes[themeIndex].surface,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColor.availableColorSchemes[themeIndex].surface,
          foregroundColor: AppColor.availableColorSchemes[themeIndex].onSurface,
          elevation: 0,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColor.availableColorSchemes[themeIndex].surface,
          selectedItemColor: AppColor.availableColorSchemes[themeIndex].primary,
          unselectedItemColor: AppColor.availableColorSchemes[themeIndex].onSurface.withValues(alpha: 0.5),
        ),
      );
    } else {
      return ThemeData(
        brightness: Brightness.light,
        fontFamily: AppStrings.primaryFont,
        colorScheme: AppColor.availableColorSchemes[0],
      );
    }
  }
}
