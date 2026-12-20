import 'package:flutter/material.dart';
import 'package:news_app/core/provider/settings_provider.dart';
import 'package:provider/provider.dart';

abstract class AppColors {
  // ==========================================
  // Base Colors
  // ==========================================

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);

  static const Color success = Color(0xFFD1FADF);
  static const Color warning = Color(0xFFFEF0C7);
  static const Color error = Color(0xFFFEE4E2);

  // ==========================================
  // Dark Palette
  // ==========================================

  static const Color darkBackground = Color(0xFF171717);
  static const Color darkSurface = Color(0xFF121212);

  static const Color darkPrimaryText = Color(0xFFFFFFFF);
  static const Color darkSecondaryText = Color(0xFFA0A0A0);

  static const Color darkIcon = Color(0xFFFFFFFF);
  static const Color darkBorder = Color(0xFF808080);
  static const Color darkDivider = Color(0xFF808080);

  static const Color darkContainer = Color(0xFF121212);
  static const Color darkHint = Color(0xFFA0A0A0);

  static const Color darkOverlay = Color(0x80000000);
  static const Color darkOverlaySurface = Color(0x8F121212);

  static const Color darkDisabled = Color(0xFF808080);
  static const Color darkNeutral = Color(0xFFD9D9D9);

  // ==========================================
  // Light Palette
  // ==========================================

  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFFFFFFF);

  static const Color lightPrimaryText = Color(0xFF171717);
  static const Color lightSecondaryText = Color(0xFFA0A0A0);

  static const Color lightIcon = Color(0xFF171717);
  static const Color lightBorder = Color(0xFFD9D9D9);
  static const Color lightDivider = Color(0xFFD9D9D9);

  static const Color lightContainer = Color(0xFFFFFFFF);
  static const Color lightHint = Color(0xFF808080);

  static const Color lightOverlay = Color(0x80000000);
  static const Color lightOverlaySurface = Color(0x8F121212);

  static const Color lightDisabled = Color(0xFF808080);
  static const Color lightNeutral = Color(0xFF121212);

  // ==========================================
  // Theme Helper
  // ==========================================

  static bool isDark(BuildContext context) {
    return Provider.of<SettingsProvider>(context,listen: false).isDark();
  }

  // ==========================================
  // Background & Surface
  // ==========================================

  static Color background(BuildContext context) =>
      isDark(context) ? darkBackground : lightBackground;

  static Color surface(BuildContext context) =>
      isDark(context) ? darkSurface : lightSurface;

  static Color container(BuildContext context) =>
      isDark(context) ? darkContainer : lightContainer;

  static Color card(BuildContext context) => surface(context);

  // ==========================================
  // Text Colors
  // ==========================================

  static Color primaryText(BuildContext context) =>
      isDark(context) ? darkPrimaryText : lightPrimaryText;

  static Color secondaryText(BuildContext context) =>
      isDark(context) ? darkSecondaryText : lightSecondaryText;

  static Color hint(BuildContext context) =>
      isDark(context) ? darkHint : lightHint;

  // ==========================================
  // Icon Colors
  // ==========================================

  static Color icon(BuildContext context) =>
      isDark(context) ? darkIcon : lightIcon;

  static Color disabled(BuildContext context) =>
      isDark(context) ? darkDisabled : lightDisabled;

  // ==========================================
  // Borders & Dividers
  // ==========================================

  static Color border(BuildContext context) =>
      isDark(context) ? darkBorder : lightBorder;

  static Color divider(BuildContext context) =>
      isDark(context) ? darkDivider : lightDivider;

  // ==========================================
  // Overlay Colors
  // ==========================================

  static Color overlay(BuildContext context) =>
      isDark(context) ? darkOverlay : lightOverlay;

  static Color overlaySurface(BuildContext context) =>
      isDark(context) ? darkOverlaySurface : lightOverlaySurface;

  // ==========================================
  // Neutral Colors
  // ==========================================

  static Color neutral(BuildContext context) =>
      isDark(context) ? darkNeutral : lightNeutral;

  // ==========================================
  // Status Colors
  // ==========================================

  static Color getSuccess() => success;
  static Color getWarning() => warning;
  static Color getError() => error;

  // ==========================================
  // Legacy Helpers
  // ==========================================

  static Color getLightSurface(BuildContext context) =>
      isDark(context) ? darkSurface : lightSurface;

  static Color getBackground(BuildContext context) => background(context);

  static Color getText(BuildContext context) => primaryText(context);

  static Color getSecondaryText(BuildContext context) => secondaryText(context);
}
