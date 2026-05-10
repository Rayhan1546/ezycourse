import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/core/theme/components/button_themes.dart';
import 'package:ezycourse/core/theme/components/component_themes.dart';
import 'package:ezycourse/core/theme/typography/text_themes.dart';
import 'package:flutter/material.dart';

class LightTheme {
  static ThemeData themeData() {
    const ColorScheme colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.lightPrimary,
      onPrimary: AppColors.lightOnPrimary,
      primaryContainer: AppColors.lightPrimaryContainer,
      onPrimaryContainer: AppColors.grey900,
      secondary: AppColors.lightSecondary,
      onSecondary: AppColors.lightOnSecondary,
      secondaryContainer: AppColors.lightSecondaryContainer,
      onSecondaryContainer: AppColors.grey900,
      tertiary: AppColors.accent,
      onTertiary: AppColors.grey900,
      tertiaryContainer: AppColors.lightSecondaryContainer,
      onTertiaryContainer: AppColors.grey900,
      error: AppColors.lightError,
      onError: AppColors.lightOnError,
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
      onSurfaceVariant: AppColors.grey500,
      outline: AppColors.grey300,
      outlineVariant: AppColors.grey200,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: AppColors.grey900,
      onInverseSurface: Colors.white,
      inversePrimary: AppColors.lightPrimaryContainer,
      surfaceTint: AppColors.lightPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      textTheme: AppTextThemes.lightTextTheme(colorScheme),
      elevatedButtonTheme: AppButtonThemes.elevatedButtonTheme(colorScheme),
      outlinedButtonTheme: AppButtonThemes.outlinedButtonTheme(colorScheme),
      textButtonTheme: AppButtonThemes.textButtonTheme(colorScheme),
      floatingActionButtonTheme: AppButtonThemes.floatingActionButtonTheme(
        colorScheme,
      ),
      appBarTheme: AppComponentThemes.lightAppBarTheme(colorScheme),
      cardTheme: AppComponentThemes.lightCardTheme(),
      inputDecorationTheme: AppComponentThemes.lightInputDecorationTheme(
        colorScheme,
      ),
      checkboxTheme: AppComponentThemes.checkboxTheme(colorScheme, false),
      radioTheme: AppComponentThemes.radioTheme(colorScheme, false),
      switchTheme: AppComponentThemes.switchTheme(colorScheme, false),
      sliderTheme: AppComponentThemes.sliderTheme(colorScheme),
      tabBarTheme: AppComponentThemes.tabBarTheme(colorScheme, false),
      dividerTheme: AppComponentThemes.dividerTheme(false),
      dialogTheme: AppComponentThemes.dialogTheme(colorScheme),
      bottomSheetTheme: AppComponentThemes.bottomSheetTheme(colorScheme),
      snackBarTheme: AppComponentThemes.snackBarTheme(false),
      bottomNavigationBarTheme: AppComponentThemes.bottomNavigationBarTheme(
        colorScheme,
        false,
      ),
    );
  }
}
