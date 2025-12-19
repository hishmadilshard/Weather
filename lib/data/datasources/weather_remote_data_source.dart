import 'package:dio/dio.dart';
import '../../models/weather_model.dart';
import '../../core/constants/app_constants.dart';

class WeatherRemoteDataSource {
  final Dio _dio = Dio();

  Future<WeatherModel> getCurrentWeather(String city) async {
    final response = await _dio.get(
      '${AppConstants.baseUrl}weather',
      queryParameters: {
        'q': city,
        'appid': AppConstants.apiKey,
        'units': 'metric',
      },
    );
    return WeatherModel.fromJson(response.data);
  }

  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    final response = await _dio.get(
      '${AppConstants.baseUrl}weather',
      queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': AppConstants.apiKey,
        'units': 'metric',
      },
    );
    return WeatherModel.fromJson(response.data);
  }

  /// ✅ FREE 5-day / 3-hour forecast
  Future<List<WeatherModel>> getForecastByCity(String city) async {
    final response = await _dio.get(
      '${AppConstants.baseUrl}forecast',
      queryParameters: {
        'q': city,
        'appid': AppConstants.apiKey,
        'units': 'metric',
      },
    );

    final List list = response.data['list'];
    return list.map((e) => WeatherModel.fromJson(e)).toList();
  }

  Future<List<dynamic>> searchCities(String query) async {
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
