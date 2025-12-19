// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:user_name_input/presentation/screens/forecast_screen.dart';

import 'data/datasources/weather_remote_data_source.dart';
import 'presentation/providers/weather_provider.dart';
import 'presentation/providers/location_provider.dart';
import 'presentation/providers/theme_provider.dart';

import 'presentation/screens/home_screen.dart';
import 'presentation/screens/search_screen.dart';
import 'presentation/screens/favorites_screen.dart';
import 'presentation/screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // DECLARE the box first
  final Box favoritesBox = await Hive.openBox('favorites');

  // CLEAR old broken data (RUN ONLY ONCE)
  // await favoritesBox.clear();

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => WeatherRemoteDataSource()),
        ChangeNotifierProvider(
          create: (context) =>
              WeatherProvider(context.read<WeatherRemoteDataSource>()),
        ),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Weather Forecast',
            themeMode: themeProvider.themeMode,
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              colorSchemeSeed: Colors.blue,
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              colorSchemeSeed: Colors.blue,
            ),
            home: const HomeScreen(), // ✅ NORMAL HOME
            routes: {
              '/search': (_) => const SearchScreen(),
              '/favorites': (_) => const FavoritesScreen(),
              '/settings': (_) => const SettingsScreen(),
              '/forecast': (_) => const ForecastScreen(),
            },
          );
        },
      ),
    );
  }
}
