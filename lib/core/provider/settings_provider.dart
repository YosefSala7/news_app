import 'package:flutter/material.dart';
import 'package:news_app/core/utils/shared_prefs_utils.dart';

class SettingsProvider extends ChangeNotifier {
  String language = "en";
  ThemeMode themeMode = ThemeMode.light;

  void setLanguage(String newLanguage) async {
    if (newLanguage == language) return;
    language = newLanguage;
    SharedPrefsUtils.setString("locale", newLanguage);
    notifyListeners();
  }

  void setTheme(ThemeMode newThemeMode) {
    if (newThemeMode == themeMode) return;
    themeMode = newThemeMode;
    if (isDark()) {
      SharedPrefsUtils.setBool("isDark", true);
    } else {
      SharedPrefsUtils.setBool("isDark", false);
    }
    notifyListeners();
  }

  void getLanguage() async {
    String storedLanguage = await SharedPrefsUtils.getString("locale");
    if (storedLanguage != "") setLanguage(storedLanguage);
  }

  void getTheme() async {
    bool storedTheme = await SharedPrefsUtils.getBool("isDark");
    if (storedTheme) {
      setTheme(ThemeMode.dark);
    } else {
      setTheme(ThemeMode.light);
    }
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
