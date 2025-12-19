
import 'package:shared_preferences/shared_preferences.dart';

class SettingsLocalDataSource {
  static const _themeKey = 'theme_mode';
  static const _tempUnitKey = 'temp_unit';
  static const _windUnitKey = 'wind_unit';

  Future<void> setTheme(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, value);
  }

  Future<String> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeKey) ?? 'system';
  }

  Future<void> setTempUnit(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tempUnitKey, value);
  }

  Future<String> getTempUnit() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tempUnitKey) ?? 'celsius';
  }

  Future<void> setWindUnit(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_windUnitKey, value);
  }

  Future<String> getWindUnit() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_windUnitKey) ?? 'ms';
  }
}
