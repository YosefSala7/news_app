import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPrefsUtils {
  static Future<bool> getBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final bool value = prefs.getBool(key)??false;
    return value;
  }

  static void setBool(String key, bool data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key,data);
  }

  static Future<String> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final String value = prefs.getString(key)??"";
    return value;
  }

  static void setString(String key, String data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key,data);
  }
}
