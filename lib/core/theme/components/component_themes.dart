import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../colors/app_colors.dart';

class AppComponentThemes {
  // --- AppBar ---
  static AppBarTheme lightAppBarTheme(ColorScheme colorScheme) {
    return AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
      iconTheme: const IconThemeData(color: Colors.white, size: 24),
      actionsIconTheme: const IconThemeData(color: Colors.white, size: 24),
    );
  }

  static AppBarTheme darkAppBarTheme(ColorScheme colorScheme) {
    return AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.primaryDark,
      foregroundColor: Colors.white,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      actionsIconTheme: const IconThemeData(color: Colors.white),
    );
  }

  // --- Cards ---
  static CardThemeData lightCardTheme() {
    return CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.grey200),
      ),
      color: AppColors.lightCardBackground,
      shadowColor: Colors.transparent,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
    );
  }

  static CardThemeData darkCardTheme() {
    return CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: AppColors.darkCardBackground,
      shadowColor: Colors.transparent,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
    );
  }

  // --- Input fields ---
  static InputDecorationTheme lightInputDecorationTheme(
    ColorScheme colorScheme,
  ) {
    return InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0.08),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      hintStyle: TextStyle(
        color: Colors.white.withOpacity(0.55),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: TextStyle(
        color: Colors.white.withOpacity(0.7),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      floatingLabelStyle: const TextStyle(
        color: Colors.white,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      prefixIconColor: Colors.white54,
      suffixIconColor: Colors.white54,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.12), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.12), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: AppColors.accent.withOpacity(0.9),
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colorScheme.error, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colorScheme.error, width: 1.5),
      ),
    );
  }

  static InputDecorationTheme darkInputDecorationTheme(
    ColorScheme colorScheme,
  ) {
    const labelAndHintColor = Color(0xFFB0BEC5);

    return InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1E4060),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: colorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: colorScheme.error, width: 1.5),
      ),
      labelStyle: const TextStyle(color: labelAndHintColor, fontSize: 14),
      hintStyle: const TextStyle(color: labelAndHintColor, fontSize: 14),
      iconColor: labelAndHintColor,
      suffixIconColor: labelAndHintColor,
      prefixIconColor: labelAndHintColor,
    );
  }

  // --- Bottom navigation ---
  static BottomNavigationBarThemeData bottomNavigationBarTheme(
    ColorScheme colorScheme,
    bool isDark,
  ) {
    return BottomNavigationBarThemeData(
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey400,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
    );
  }

  // --- Tab bar ---
  static TabBarThemeData tabBarTheme(ColorScheme colorScheme, bool isDark) {
    return TabBarThemeData(
      labelColor: AppColors.primary,
      unselectedLabelColor: isDark ? AppColors.grey400 : AppColors.grey500,
      indicatorColor: AppColors.primary,
      dividerColor: isDark ? AppColors.grey700 : AppColors.grey200,
      indicatorSize: TabBarIndicatorSize.tab,
      tabAlignment: TabAlignment.start,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 13,
      ),
    );
  }

  // --- Dialog ---
  static DialogThemeData dialogTheme(ColorScheme colorScheme) {
    return DialogThemeData(
      backgroundColor: Colors.white,
      elevation: 4,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      titleTextStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.grey900,
      ),
      contentTextStyle: const TextStyle(
        fontSize: 14,
        color: AppColors.grey600,
        height: 1.5,
      ),
    );
  }

  // --- Bottom sheet ---
  static BottomSheetThemeData bottomSheetTheme(ColorScheme colorScheme) {
    return BottomSheetThemeData(
      backgroundColor: colorScheme.surface,
      elevation: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
    );
  }

  // --- Divider ---
  static DividerThemeData dividerTheme(bool isDark) {
    return DividerThemeData(
      color: isDark ? AppColors.grey700 : AppColors.grey200,
      thickness: 1,
      space: 1,
    );
  }

  // --- Snackbar ---
  static SnackBarThemeData snackBarTheme(bool isDark) {
    return SnackBarThemeData(
      backgroundColor: AppColors.grey900,
      contentTextStyle: const TextStyle(color: Colors.white, fontSize: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      behavior: SnackBarBehavior.floating,
    );
  }

  // --- Checkbox ---
  static CheckboxThemeData checkboxTheme(ColorScheme colorScheme, bool isDark) {
    return CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return Colors.transparent;
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      side: BorderSide(color: isDark ? AppColors.grey600 : AppColors.grey400),
    );
  }

  // --- Radio ---
  static RadioThemeData radioTheme(ColorScheme colorScheme, bool isDark) {
    return RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return isDark ? AppColors.grey600 : AppColors.grey400;
      }),
    );
  }

  // --- Switch ---
  static SwitchThemeData switchTheme(ColorScheme colorScheme, bool isDark) {
    return SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return AppColors.grey400;
      }),
      trackColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary.withAlpha(100);
        }
        return isDark ? AppColors.grey700 : AppColors.grey300;
      }),
    );
  }

  // --- Slider ---
  static SliderThemeData sliderTheme(ColorScheme colorScheme) {
    return SliderThemeData(
      activeTrackColor: AppColors.primary,
      inactiveTrackColor: AppColors.primary.withAlpha(60),
      thumbColor: AppColors.primary,
      overlayColor: AppColors.primary.withAlpha(40),
    );
  }
}
