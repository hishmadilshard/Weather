import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  String temperatureUnit = 'celsius';
  String windUnit = 'kmh';

  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    final theme = prefs.getString('theme') ?? 'system';
    temperatureUnit = prefs.getString('temp_unit') ?? 'celsius';
    windUnit = prefs.getString('wind_unit') ?? 'kmh';

    _themeMode = theme == 'dark'
        ? ThemeMode.dark
        : theme == 'light'
            ? ThemeMode.light
            : ThemeMode.system;

    notifyListeners();
  }

  Future<void> setTheme(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', value);

    _themeMode = value == 'dark'
        ? ThemeMode.dark
        : value == 'light'
            ? ThemeMode.light
            : ThemeMode.system;

    notifyListeners();
  }

  Future<void> setTemperatureUnit(String unit) async {
    temperatureUnit = unit;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('temp_unit', unit);
    notifyListeners();
  }

  Future<void> setWindUnit(String unit) async {
    windUnit = unit;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('wind_unit', unit);
    notifyListeners();
  }
}
