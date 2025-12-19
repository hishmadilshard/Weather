// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/location_provider.dart';
import '../providers/weather_provider.dart';
import '../providers/theme_provider.dart';
import '../../models/weather_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadWeather();
    });
  }

  Future<void> _loadWeather() async {
    final location = context.read<LocationProvider>();
    final weather = context.read<WeatherProvider>();

    await location.getCurrentLocation();

    if (location.position != null) {
      await weather.fetchWeatherByLocation(
        location.position!.latitude,
        location.position!.longitude,
      );
    } else {
      await weather.fetchWeatherByCity('Colombo');
    }
  }

  // ================= UNIT HELPERS =================
  double _displayTemp(double tempC, ThemeProvider theme) {
    if (theme.temperatureUnit == 'fahrenheit') {
      return (tempC * 9 / 5) + 32;
    }
    return tempC;
  }

  String _displayWind(double speedMs, ThemeProvider theme) {
    switch (theme.windUnit) {
      case 'kmh':
        return '${(speedMs * 3.6).toStringAsFixed(1)} km/h';
      case 'mph':
        return '${(speedMs * 2.237).toStringAsFixed(1)} mph';
      default:
        return '${speedMs.toStringAsFixed(1)} m/s';
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();
    final location = context.watch<LocationProvider>();
    final theme = context.watch<ThemeProvider>();

    if (location.isLoading || weatherProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (weatherProvider.currentWeather == null) {
      return const Scaffold(
        body: Center(child: Text('No weather data')),
      );
    }

    final WeatherModel w = weatherProvider.currentWeather!;
    final bool isFav = weatherProvider.isFavorite(w.name);

    return Scaffold(
      backgroundColor: const Color(0xFF2FA4B9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2FA4B9),
        elevation: 0,
        title: const Text('Weather Forecast'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : Colors.white,
            ),
            onPressed: () {
              weatherProvider.addFavorite(w);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('City added to favorites')),
              );

              Navigator.pushNamed(context, '/favorites');
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _mainCard(w, theme),
            const SizedBox(height: 16),
            _infoRow(w, theme),
            const SizedBox(height: 20),
            _forecastButton(),
          ],
        ),
      ),
    );
  }

  // ================= MAIN WEATHER CARD =================
  Widget _mainCard(WeatherModel w, ThemeProvider theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Text(
            w.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${_displayTemp(w.main.temp, theme).toStringAsFixed(1)}°'
            '${theme.temperatureUnit == 'celsius' ? 'C' : 'F'}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 52,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            w.weather.first.description,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ================= INFO ROW =================
  Widget _infoRow(WeatherModel w, ThemeProvider theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _infoTile('Humidity', '${w.main.humidity}%'),
        _infoTile('Wind', _displayWind(w.wind.speed, theme)),
        _infoTile('Pressure', '${w.main.pressure} hPa'),
      ],
    );
  }

  Widget _infoTile(String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.25),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= FORECAST BUTTON =================
  Widget _forecastButton() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/forecast'),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.25),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'View 5-Day Forecast',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
  