import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class SettingsProvider with ChangeNotifier {
  bool _isFahrenheit = false;
  bool _isMph = false;
  ThemeMode _themeMode = ThemeMode.system;

  bool get isFahrenheit => _isFahrenheit;
  bool get isMph => _isMph;
  ThemeMode get themeMode => _themeMode;

  SettingsProvider() {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isFahrenheit = prefs.getBool(AppConstants.keyTempUnit) ?? false;
    _isMph = prefs.getBool(AppConstants.keyWindUnit) ?? false;
    
    final themeString = prefs.getString(AppConstants.keyThemeMode) ?? 'system';
    if (themeString == 'light') {
      _themeMode = ThemeMode.light;
    } else if (themeString == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  Future<void> toggleTempUnit(bool value) async {
    _isFahrenheit = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyTempUnit, _isFahrenheit);
    notifyListeners();
  }

  Future<void> toggleWindUnit(bool value) async {
    _isMph = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyWindUnit, _isMph);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    String modeStr = 'system';
    if (mode == ThemeMode.light) modeStr = 'light';
    if (mode == ThemeMode.dark) modeStr = 'dark';
    await prefs.setString(AppConstants.keyThemeMode, modeStr);
    notifyListeners();
  }
}
