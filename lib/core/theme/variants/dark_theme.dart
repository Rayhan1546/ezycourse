import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/core/theme/components/button_themes.dart';
import 'package:ezycourse/core/theme/components/component_themes.dart';
import 'package:ezycourse/core/theme/typography/text_themes.dart';
import 'package:flutter/material.dart';

class DarkTheme {
  static ThemeData themeData() {
    const ColorScheme colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkOnPrimary,
      primaryContainer: AppColors.darkPrimaryContainer,
      onPrimaryContainer: Colors.white,
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkOnSecondary,
      secondaryContainer: AppColors.darkSecondaryContainer,
      onSecondaryContainer: Colors.white,
      tertiary: AppColors.accent,
      onTertiary: AppColors.grey900,
      tertiaryContainer: AppColors.darkSecondaryContainer,
      onTertiaryContainer: AppColors.accent,
      error: AppColors.darkError,
      onError: AppColors.darkOnError,
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
      onSurfaceVariant: AppColors.grey400,
      outline: AppColors.grey700,
      outlineVariant: AppColors.grey800,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: AppColors.grey100,
      onInverseSurface: Colors.black,
      inversePrimary: AppColors.lightPrimary,
      surfaceTint: AppColors.darkPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      textTheme: AppTextThemes.darkTextTheme(colorScheme),
      elevatedButtonTheme: AppButtonThemes.elevatedButtonTheme(colorScheme),
      outlinedButtonTheme: AppButtonThemes.outlinedButtonTheme(colorScheme),
      textButtonTheme: AppButtonThemes.textButtonTheme(colorScheme),
      floatingActionButtonTheme: AppButtonThemes.floatingActionButtonTheme(
        colorScheme,
      ),
      appBarTheme: AppComponentThemes.darkAppBarTheme(colorScheme),
      cardTheme: AppComponentThemes.darkCardTheme(),
      inputDecorationTheme: AppComponentThemes.darkInputDecorationTheme(
        colorScheme,
      ),
      checkboxTheme: AppComponentThemes.checkboxTheme(colorScheme, true),
      radioTheme: AppComponentThemes.radioTheme(colorScheme, true),
      switchTheme: AppComponentThemes.switchTheme(colorScheme, true),
      sliderTheme: AppComponentThemes.sliderTheme(colorScheme),
      tabBarTheme: AppComponentThemes.tabBarTheme(colorScheme, true),
      dividerTheme: AppComponentThemes.dividerTheme(true),
      dialogTheme: AppComponentThemes.dialogTheme(colorScheme),
      bottomSheetTheme: AppComponentThemes.bottomSheetTheme(colorScheme),
      snackBarTheme: AppComponentThemes.snackBarTheme(true),
      bottomNavigationBarTheme: AppComponentThemes.bottomNavigationBarTheme(
        colorScheme,
        true,
      ),
    );
  }
}
