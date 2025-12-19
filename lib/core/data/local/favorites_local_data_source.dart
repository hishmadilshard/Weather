// ignore_for_file: depend_on_referenced_packages, strict_top_level_inference
import 'package:hive/hive.dart';
import '../../../models/weather_model.dart';

class FavoritesLocalDataSource {
  late Box<WeatherModel> _favoritesBox;

  Future<void> init() async {
    _favoritesBox = await Hive.openBox<WeatherModel>('favorites');
  }

  Future<void> addFavorite(WeatherModel city) async {
    await _favoritesBox.put(city.id, city);
  }

  Future<List<WeatherModel>> getFavorites() async {
    return _favoritesBox.values.toList();
  }

  Future<void> removeFavorite(int cityId) async {
    await _favoritesBox.delete(cityId);
  }

  Future<bool> isFavorite(int cityId) async {
    return _favoritesBox.containsKey(cityId);
  }

  Future<void> clearFavorites() async {
    await _favoritesBox.clear();
  }

  Future<void> close() async {
    await _favoritesBox.close();
  }
}

extension on WeatherModel {
   get id => null;
}

