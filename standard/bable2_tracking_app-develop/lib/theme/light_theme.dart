import 'package:bable2_tracking_app/theme/color_schemes/color_schemes.dart';
import 'package:flutter/material.dart';

class UILightTheme {
  static ThemeData get main => _common(UIMainColorScheme.light);

  static ThemeData get onboarding => _common(UIOnboardingColorScheme.light);

  static ThemeData get goals => _common(UIGoalsColorScheme.light);

  static ThemeData get diary => _common(UIDiaryColorScheme.light);

  static ThemeData get reminders => _common(UIRemindersColorScheme.light);

  static ThemeData get faq => _common(UIFaqColorScheme.light);

  static ThemeData _common(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Gotham',
      colorScheme: colorScheme,
      appBarTheme: const AppBarTheme(
        elevation: 4,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
