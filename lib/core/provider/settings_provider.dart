import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  String language = "en";
  ThemeMode themeMode = ThemeMode.dark;

  void setLanguage(String newLanguage) {
    if (newLanguage == language) return;
    language = newLanguage;
    notifyListeners();
  }

  void setTheme(ThemeMode newThemeMode) {
    if (newThemeMode == themeMode) return;
    themeMode = newThemeMode;
    notifyListeners();
  }

  bool isDark() {
    return themeMode == ThemeMode.dark;
  }

  void toggleTheme() {
    if (isDark()) {
      setTheme(ThemeMode.light);
    } else {
      setTheme(ThemeMode.dark);
    }
  }
}
