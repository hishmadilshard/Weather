class WeatherModel {
  final String name;
  final Main main;
  final List<Weather> weather;
  final Wind wind;
  final int dt; // unix timestamp

  WeatherModel({
    required this.name,
    required this.main,
    required this.weather,
    required this.wind,
    required this.dt,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      name: json['name'] ?? '',
      main: Main.fromJson(
        Map<String, dynamic>.from(json['main'] ?? {}),
      ),
      weather: (json['weather'] as List? ?? [])
          .map(
            (e) => Weather.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
      wind: Wind.fromJson(
        Map<String, dynamic>.from(json['wind'] ?? {}),
      ),
      dt: json['dt'] ?? 0,
    );
  }

  /// ✅ Used when saving to Hive
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'dt': dt,
      'main': main.toJson(),
      'weather': weather.map((e) => e.toJson()).toList(),
      'wind': wind.toJson(),
    };
  }
}

// ================= MAIN =================
class Main {
  final double temp;
  final int humidity;
  final int pressure;

  Main({
    required this.temp,
    required this.humidity,
    required this.pressure,
  });

  factory Main.fromJson(Map<String, dynamic> json) {
    return Main(
      temp: (json['temp'] as num?)?.toDouble() ?? 0.0,
      humidity: (json['humidity'] as num?)?.toInt() ?? 0,
      pressure: (json['pressure'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temp': temp,
      'humidity': humidity,
      'pressure': pressure,
    };
  }
}

// ================= WEATHER =================
class Weather {
  final String description;
  final String icon;

  Weather({
    required this.description,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      description: json['description'] ?? '',
      icon: json['icon'] ?? '01d',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'icon': icon,
    };
  }
}

// ================= WIND =================
class Wind {
  final double speed;

  Wind({required this.speed});

  factory Wind.fromJson(Map<String, dynamic> json) {
    return Wind(
      speed: (json['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'speed': speed,
    };
  }
}
