import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('Appearance'),
          // Card(
          //   child: Column(
          //     children: [
          //       ListTile(
          //         // title: const Text('Theme'),
          //         // subtitle: const Text('Light / Dark / System'),
          //         // trailing: DropdownButton<String>(
          //         //   value: _themeToString(themeProvider.themeMode),
          //         //   items: const [
          //         //     DropdownMenuItem(
          //         //       value: 'system',
          //         //       child: Text('System'),
          //         //     ),
          //         //     DropdownMenuItem(
          //         //       value: 'light',
          //         //       child: Text('Light'),
          //         //     ),
          //         //     DropdownMenuItem(
          //         //       value: 'dark',
          //         //       child: Text('Dark'),
          //         //     ),
          //         //   ],
          //         //   onChanged: (value) {
          //         //     if (value != null) {
          //         //       themeProvider.setTheme(value);
          //         //     }
          //         //   },
          //         // ),
          //       ),
          //     ],
          //   ),
          // ),

          const SizedBox(height: 24),

          _sectionTitle('Units'),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Temperature Unit'),
                  subtitle: const Text('Celsius / Fahrenheit'),
                  trailing: DropdownButton<String>(
                    value: themeProvider.temperatureUnit,
                    items: const [
                      DropdownMenuItem(
                        value: 'celsius',
                        child: Text('Celsius (°C)'),
                      ),
                      DropdownMenuItem(
                        value: 'fahrenheit',
                        child: Text('Fahrenheit (°F)'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        themeProvider.setTemperatureUnit(value);
                      }
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Wind Speed Unit'),
                  subtitle: const Text('km/h / mph / m/s'),
                  trailing: DropdownButton<String>(
                    value: themeProvider.windUnit,
                    items: const [
                      DropdownMenuItem(
                        value: 'kmh',
                        child: Text('km/h'),
                      ),
                      DropdownMenuItem(
                        value: 'mph',
                        child: Text('mph'),
                      ),
                      DropdownMenuItem(
                        value: 'ms',
                        child: Text('m/s'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        themeProvider.setWindUnit(value);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // _sectionTitle('About'),
          // Card(
          //   child: Column(
          //     children: const [
          //       ListTile(
          //         leading: Icon(Icons.info_outline),
          //         title: Text('App Name'),
          //         subtitle: Text('Weather Forecast'),
          //       ),
          //       // Divider(height: 1),
          //       // ListTile(
          //       //   leading: Icon(Icons.verified),
          //       //   title: Text('Version'),
          //       //   subtitle: Text('1.0.0'),
          //       // ),
          //       Divider(height: 1),
          //       ListTile(
          //         leading: Icon(Icons.cloud),
          //         title: Text('Weather Data'),
          //         subtitle: Text('OpenWeatherMap API'),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // String _themeToString(ThemeMode mode) {
  //   switch (mode) {
  //     case ThemeMode.light:
  //       return 'light';
  //     case ThemeMode.dark:
  //       return 'dark';
  //     case ThemeMode.system:
  //     default:
  //       return 'system';
  //   }
  // }
}
