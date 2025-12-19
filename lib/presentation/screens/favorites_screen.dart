import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/weather_model.dart';
import '../providers/weather_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final favorites = provider.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Cities'),
      ),
      body: favorites.isEmpty
          ? _emptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final WeatherModel city = favorites[index];

                final description = city.weather.isNotEmpty
                    ? city.weather.first.description
                    : 'No data';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Image.network(
                      'https://openweathermap.org/img/wn/${city.weather.isNotEmpty ? city.weather.first.icon : '01d'}@2x.png',
                      width: 40,
                    ),
                    title: Text(
                      city.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${city.main.temp.toStringAsFixed(1)}°C • $description',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        provider.removeFavorite(city.name);
                      },
                    ),
                    onTap: () async {
                      await provider.fetchWeatherByCity(city.name);
                      if (context.mounted) Navigator.pop(context);
                    },
                  ),
                );
              },
            ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.favorite_border, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No favorite cities',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Text(
            'Tap the heart icon on Home to add a city',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
