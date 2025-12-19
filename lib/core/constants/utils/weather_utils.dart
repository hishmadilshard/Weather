import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeatherUtils {
  static String formatTemperature(double temp, String unit) {
    if (unit == 'fahrenheit') {
      final fahrenheit = (temp * 9/5) + 32;
      return '${fahrenheit.toStringAsFixed(1)}°F';
    }
    return '${temp.toStringAsFixed(1)}°C';
  }

  static String formatWindSpeed(double speed, String unit) {
    switch (unit) {
      case 'mph':
        final mph = speed * 2.237;
        return '${mph.toStringAsFixed(1)} mph';
      case 'ms':
        return '${speed.toStringAsFixed(1)} m/s';
      default:
        final kmh = speed * 3.6;
        return '${kmh.toStringAsFixed(1)} km/h';
    }
  }

  static String formatDateTime(int timestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return DateFormat('EEE, MMM d, h:mm a').format(date);
  }

  static String formatDate(int timestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return DateFormat('EEE, MMM d').format(date);
  }

  static String formatTime(int timestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return DateFormat('h:mm a').format(date);
  }

  static String getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return '☀️';
      case 'clouds':
        return '☁️';
      case 'rain':
        return '🌧️';
      case 'drizzle':
        return '🌦️';
      case 'thunderstorm':
        return '⛈️';
      case 'snow':
        return '❄️';
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
      case 'sand':
      case 'ash':
      case 'squall':
      case 'tornado':
        return '🌫️';
      default:
        return '🌤️';
    }
  }

  static Color getTemperatureColor(double temp) {
    if (temp < 0) return Colors.blue[900]!;
    if (temp < 10) return Colors.blue[600]!;
    if (temp < 20) return Colors.green[600]!;
    if (temp < 30) return Colors.orange[600]!;
    return Colors.red[600]!;
  }
}