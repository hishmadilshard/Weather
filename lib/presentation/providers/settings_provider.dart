import 'package:flutter/material.dart';
import '../../data/local/settings_local_data_source.dart';

class SettingsProvider extends ChangeNotifier {
  final _storage = SettingsLocalDataSource();

  String tempUnit = 'celsius';
  String windUnit = 'ms';

  SettingsProvider() {
    _load();
  }

  void _load() async {
    tempUnit = await _storage.getTempUnit();
    windUnit = await _storage.getWindUnit();
    notifyListeners();
  }

  void setTempUnit(String value) {
    tempUnit = value;
    _storage.setTempUnit(value);
    notifyListeners();
  }

  void setWindUnit(String value) {
    windUnit = value;
    _storage.setWindUnit(value);
    notifyListeners();
  }
}
