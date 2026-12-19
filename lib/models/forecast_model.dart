class ForecastModel {
  final DateTime dateTime;
  final double temperature;
  final double tempMin;
  final double tempMax;
  final String condition;
  final String description;
  final String iconCode;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final double pop; // Probability of precipitation

  ForecastModel({
    required this.dateTime,
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.pop,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] ?? {};
    final weatherList = (json['weather'] as List?) ?? [{}];
    final weather = weatherList.first;
    final wind = json['wind'] ?? {};

    return ForecastModel(
      dateTime: json['dt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000, isUtc: true).toLocal()
          : DateTime.now(),
      temperature: (main['temp'] ?? 0.0).toDouble(),
      tempMin: (main['temp_min'] ?? main['temp'] ?? 0.0).toDouble(),
      tempMax: (main['temp_max'] ?? main['temp'] ?? 0.0).toDouble(),
      condition: weather['main'] ?? 'Clear',
      description: weather['description'] ?? 'clear sky',
      iconCode: weather['icon'] ?? '01d',
      humidity: main['humidity'] ?? 50,
      windSpeed: (wind['speed'] ?? 3.5).toDouble(),
      pressure: main['pressure'] ?? 1013,
      pop: (json['pop'] ?? 0.0).toDouble(),
    );
  }
}
