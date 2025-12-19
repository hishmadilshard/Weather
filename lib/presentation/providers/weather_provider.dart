import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../data/datasources/weather_remote_data_source.dart';
import '../../models/weather_model.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherRemoteDataSource _dataSource;
  WeatherProvider(this._dataSource);

  WeatherModel? _currentWeather;
  List<WeatherModel> _forecast = [];

  bool _isLoading = false;
  String? _error;

  final Box _favoritesBox = Hive.box('favorites');

  WeatherModel? get currentWeather => _currentWeather;
  List<WeatherModel> get forecast => _forecast;
  bool get isLoading => _isLoading;
  String? get error => _error;

  

  // ================= CURRENT WEATHER =================
  Future<void> fetchWeatherByCity(String city) async {
    _setLoading(true);
    try {
      _currentWeather = await _dataSource.getCurrentWeather(city);
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  Future<void> fetchWeatherByLocation(double lat, double lon) async {
    _setLoading(true);
    try {
      _currentWeather = await _dataSource.getWeatherByLocation(lat, lon);
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  // ================= FORECAST =================
  Future<void> fetchForecast(String city) async {
    _setLoading(true);
    try {
      _forecast = await _dataSource.getForecastByCity(city);
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  // ================= FAVORITES =================
  List<WeatherModel> get favorites {
    return _favoritesBox.values
        .map((e) => WeatherModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  bool isFavorite(String city) => _favoritesBox.containsKey(city);

  void addFavorite(WeatherModel weather) {
    _favoritesBox.put(weather.name, {
      'name': weather.name,
      'main': {
        'temp': weather.main.temp,
        'humidity': weather.main.humidity,
        'pressure': weather.main.pressure,
      },
      'weather': [
        {'description': weather.weather.first.description}
      ],
      'wind': {'speed': weather.wind.speed},
    });
    notifyListeners();
  }

  void removeFavorite(String city) {
    _favoritesBox.delete(city);
    notifyListeners();
  }

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }
}

