import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_colors.dart';

abstract class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    canvasColor: AppColors.lightBackground,
    disabledColor: AppColors.lightDisabled,
    hintColor: AppColors.lightHint,
    dividerColor: AppColors.lightDivider,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.lightPrimaryText,
      onPrimary: AppColors.white,
      secondary: AppColors.lightSecondaryText,
      onSecondary: AppColors.black,
      error: AppColors.error,
      onError: AppColors.black,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightPrimaryText,
      outline: AppColors.lightBorder,
      outlineVariant: AppColors.lightDivider,
      scrim: AppColors.lightOverlay,
      surfaceContainer: AppColors.lightContainer,
      surfaceContainerHighest: AppColors.lightNeutral,
    ),
    iconTheme: const IconThemeData(color: AppColors.lightIcon),
    dividerTheme: const DividerThemeData(
      color: AppColors.lightDivider,
      thickness: 1,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.lightIcon),
    ),
    cardTheme: CardThemeData(
      color: AppColors.lightContainer,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.lightBorder),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(color: AppColors.lightHint),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lightBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lightPrimaryText),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    ),
    textTheme: const TextTheme(
      // ---------------- Display ----------------
      // size: 57 | lineHeight: 64 | weight: regular | spacing: -0.25
      displayLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 57,
        height: 64 / 57,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.25,
        color: AppColors.lightPrimaryText,
      ),
      // size: 45 | lineHeight: 52 | weight: regular | spacing: 0.0
      displayMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 45,
        height: 52 / 45,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.lightPrimaryText,
      ),
      // size: 36 | lineHeight: 44 | weight: regular | spacing: 0.0
      displaySmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 36,
        height: 44 / 36,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.lightPrimaryText,
      ),

      // ---------------- Headline ----------------
      // size: 32 | lineHeight: 40 | weight: regular | spacing: 0.0
      headlineLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.lightPrimaryText,
      ),
      // size: 28 | lineHeight: 36 | weight: regular | spacing: 0.0
      headlineMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 28,
        height: 36 / 28,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.lightPrimaryText,
      ),
      // size: 24 | lineHeight: 32 | weight: regular | spacing: 0.0
      headlineSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.lightPrimaryText,
      ),

      // ---------------- Title ----------------
      // size: 22 | lineHeight: 28 | weight: regular | spacing: 0.0
      titleLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.lightPrimaryText,
      ),
      // size: 20 | lineHeight: 24 | weight: medium | spacing: 0.15
      titleMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 20,
        height: 24 / 20,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.15,
        color: AppColors.lightPrimaryText,
      ),
      // size: 14 | lineHeight: 20 | weight: medium | spacing: 0.1
      titleSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: AppColors.lightPrimaryText,
      ),

      // ---------------- Body ----------------
      // size: 16 | lineHeight: 24 | weight: regular | spacing: 0.5
      bodyLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        color: AppColors.lightPrimaryText,
      ),
      // size: 14 | lineHeight: 20 | weight: regular | spacing: 0.25
      bodyMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        color: AppColors.lightPrimaryText,
      ),
      // size: 12 | lineHeight: 16 | weight: regular | spacing: 0.4
      bodySmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        color: AppColors.lightSecondaryText,
      ),

      // ---------------- Label ----------------
      // size: 14 | lineHeight: 20 | weight: medium | spacing: 0.1
      labelLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: AppColors.lightPrimaryText,
      ),
      // size: 12 | lineHeight: 16 | weight: medium | spacing: 0.5
      labelMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: AppColors.lightSecondaryText,
      ),
      // size: 11 | lineHeight: 16 | weight: medium | spacing: 0.5
      labelSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 11,
        height: 16 / 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: AppColors.lightSecondaryText,
      ),
    ),
  );

  // ==========================================
  // Dark Theme
  // ==========================================
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    canvasColor: AppColors.darkBackground,
    disabledColor: AppColors.darkDisabled,
    hintColor: AppColors.darkHint,
    dividerColor: AppColors.darkDivider,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkPrimaryText,
      onPrimary: AppColors.black,
      secondary: AppColors.darkSecondaryText,
      onSecondary: AppColors.black,
      error: AppColors.error,
      onError: AppColors.black,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkPrimaryText,
      outline: AppColors.darkBorder,
      outlineVariant: AppColors.darkDivider,
      scrim: AppColors.darkOverlay,
      surfaceContainer: AppColors.darkContainer,
      surfaceContainerHighest: AppColors.darkNeutral,
    ),
    iconTheme: const IconThemeData(color: AppColors.darkIcon),
    dividerTheme: const DividerThemeData(
      color: AppColors.darkDivider,
      thickness: 1,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.darkIcon),
    ),
    cardTheme: CardThemeData(
      color: AppColors.darkContainer,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.darkBorder),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(color: AppColors.darkHint),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.darkBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.darkPrimaryText),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    ),
    textTheme: const TextTheme(
      // ---------------- Display ----------------
      // size: 57 | lineHeight: 64 | weight: regular | spacing: -0.25
      displayLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 57,
        height: 64 / 57,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.25,
        color: AppColors.darkPrimaryText,
      ),
      // size: 45 | lineHeight: 52 | weight: regular | spacing: 0.0
      displayMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 45,
        height: 52 / 45,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.darkPrimaryText,
      ),
      // size: 36 | lineHeight: 44 | weight: regular | spacing: 0.0
      displaySmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 36,
        height: 44 / 36,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.darkPrimaryText,
      ),

      // ---------------- Headline ----------------
      // size: 32 | lineHeight: 40 | weight: regular | spacing: 0.0
      headlineLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.darkPrimaryText,
      ),
      // size: 28 | lineHeight: 36 | weight: regular | spacing: 0.0
      headlineMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 28,
        height: 36 / 28,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.darkPrimaryText,
      ),
      // size: 24 | lineHeight: 32 | weight: regular | spacing: 0.0
      headlineSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.darkPrimaryText,
      ),

      // ---------------- Title ----------------
      // size: 22 | lineHeight: 28 | weight: regular | spacing: 0.0
      titleLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        color: AppColors.darkPrimaryText,
      ),
      // size: 20  | lineHeight: 24 | weight: medium | spacing: 0.15
      titleMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 20,
        height: 24 / 20,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.15,
        color: AppColors.darkPrimaryText,
      ),
      // size: 14 | lineHeight: 20 | weight: medium | spacing: 0.1
      titleSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: AppColors.darkPrimaryText,
      ),

      // ---------------- Body ----------------
      // size: 16 | lineHeight: 24 | weight: regular | spacing: 0.5
      bodyLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        color: AppColors.darkPrimaryText,
      ),
      // size: 14 | lineHeight: 20 | weight: regular | spacing: 0.25
      bodyMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        color: AppColors.darkPrimaryText,
      ),
      // size: 12 | lineHeight: 16 | weight: regular | spacing: 0.4
      bodySmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        color: AppColors.darkSecondaryText,
      ),

      // ---------------- Label ----------------
      // size: 14 | lineHeight: 20 | weight: medium | spacing: 0.1
      labelLarge: TextStyle(
        fontFamily: "Inter",
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: AppColors.darkPrimaryText,
      ),
      // size: 12 | lineHeight: 16 | weight: medium | spacing: 0.5
      labelMedium: TextStyle(
        fontFamily: "Inter",
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: AppColors.darkSecondaryText,
      ),
      // size: 11 | lineHeight: 16 | weight: medium | spacing: 0.5
      labelSmall: TextStyle(
        fontFamily: "Inter",
        fontSize: 11,
        height: 16 / 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: AppColors.darkSecondaryText,
      ),
    ),
  );
}
