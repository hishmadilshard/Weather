// ignore_for_file: dead_code

import 'package:flutter/material.dart';
import '../../models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;
  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${weather.name}, ${weather.name}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              '${weather.main.temp.toStringAsFixed(1)}°C',
              style: const TextStyle(fontSize: 36),
            ),
            const SizedBox(height: 8),
            Text(weather.weather.isNotEmpty
                ? weather.weather.first.description
                : ''),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Humidity: ${weather.main.humidity}%'),
                Text('Wind: ${weather.wind.speed} m/s'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
