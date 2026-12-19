class WeatherModel {
  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final int visibility;
  final double? uvi;
  final String condition;
  final String description;
  final String iconCode;
  final DateTime sunrise;
  final DateTime sunset;
  final DateTime dateTime;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.visibility,
    this.uvi,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.sunrise,
    required this.sunset,
    required this.dateTime,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] ?? {};
    final weatherList = (json['weather'] as List?) ?? [{}];
    final weather = weatherList.first;
    final wind = json['wind'] ?? {};
    final sys = json['sys'] ?? {};

    return WeatherModel(
      cityName: json['name'] ?? 'Unknown',
      country: sys['country'] ?? '',
      temperature: (main['temp'] ?? 0.0).toDouble(),
      feelsLike: (main['feels_like'] ?? 0.0).toDouble(),
      tempMin: (main['temp_min'] ?? 0.0).toDouble(),
      tempMax: (main['temp_max'] ?? 0.0).toDouble(),
      humidity: main['humidity'] ?? 0,
      windSpeed: (wind['speed'] ?? 0.0).toDouble(),
      pressure: main['pressure'] ?? 1013,
      visibility: json['visibility'] ?? 10000,
      uvi: json['uvi'] != null ? (json['uvi']).toDouble() : null,
      condition: weather['main'] ?? 'Clear',
      description: weather['description'] ?? 'clear sky',
      iconCode: weather['icon'] ?? '01d',
      sunrise: sys['sunrise'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(sys['sunrise'] * 1000, isUtc: true).toLocal()
          : DateTime.now().subtract(const Duration(hours: 6)),
      sunset: sys['sunset'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(sys['sunset'] * 1000, isUtc: true).toLocal()
          : DateTime.now().add(const Duration(hours: 6)),
      dateTime: json['dt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000, isUtc: true).toLocal()
          : DateTime.now(),
    );
  }
}
