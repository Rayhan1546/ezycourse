import 'package:flutter/material.dart';
import 'package:ezycourse/presentation/theme/variants/dark_theme.dart';
import 'package:ezycourse/presentation/theme/variants/light_theme.dart';

abstract class AppTheme {
  ThemeData get themeData;

  factory AppTheme(Brightness brightness) {
    return switch (brightness) {
      Brightness.dark => _DarkAppTheme(),
      Brightness.light => _LightAppTheme(),
    };
  }
}

class _LightAppTheme implements AppTheme {
  @override
  ThemeData get themeData => LightTheme.themeData();
}

class _DarkAppTheme implements AppTheme {
  @override
  ThemeData get themeData => DarkTheme.themeData();
}
