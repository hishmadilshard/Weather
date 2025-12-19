import 'package:dio/dio.dart';
import 'package:user_name_input/core/constants/app_constants.dart';
import 'package:user_name_input/models/weather_model.dart';


class WeatherRemoteDataSource {
  final Dio _dio = Dio();

  /// 🌤 Get weather by city name
  Future<WeatherModel> getWeatherByCity(String city) async {
    final response = await _dio.get(
      '${AppConstants.baseUrl}${AppConstants.currentWeather}',
      queryParameters: {
        'q': city,
        'appid': AppConstants.apiKey,
        'units': 'metric', // ✅ Celsius
      },
    );

    return WeatherModel.fromJson(response.data);
  }
  Future<List<dynamic>> getForecastByCity(String city) async {
  final response = await _dio.get(
    '${AppConstants.baseUrl}forecast',
    queryParameters: {
      'q': city,
      'appid': AppConstants.apiKey,
      'units': 'metric',
    },
  );

  return response.data['list'];
}

  /// 📍 Get weather by GPS location
  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    final response = await _dio.get(
      '${AppConstants.baseUrl}${AppConstants.currentWeather}',
      queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': AppConstants.apiKey,
        'units': 'metric', // ✅ Celsius
      },
    );

    return WeatherModel.fromJson(response.data);
  }

  /// 🔍 City search (Geo API)
  Future<List<dynamic>> searchCities(String query) async {
    if (query.length < 3) return [];

    final response = await _dio.get(
      'https://api.openweathermap.org/geo/1.0/direct',
      queryParameters: {
        'q': query,
        'limit': 5,
        'appid': AppConstants.apiKey,
      },
    );

    return response.data;
  }
}
