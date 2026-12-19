import 'dart:async';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import 'weather_service.dart';

class MockWeatherService implements WeatherService {
  // Map of mock data for supported cities
  final Map<String, Map<String, dynamic>> _mockDatabase = {
    'islamabad': {
      'name': 'Islamabad',
      'sys': {'country': 'PK', 'sunrise': 1711936800, 'sunset': 1711981800},
      'main': {'temp': 24.5, 'feels_like': 25.0, 'temp_min': 20.0, 'temp_max': 27.0, 'humidity': 45, 'pressure': 1012},
      'wind': {'speed': 4.2},
      'visibility': 10000,
      'weather': [{'main': 'Sunny', 'description': 'clear blue sky', 'icon': '01d'}],
      'dt': 1711950000,
      'uvi': 6.2,
    },
    'lahore': {
      'name': 'Lahore',
      'sys': {'country': 'PK', 'sunrise': 1711936500, 'sunset': 1711981500},
      'main': {'temp': 32.0, 'feels_like': 34.5, 'temp_min': 28.0, 'temp_max': 35.0, 'humidity': 55, 'pressure': 1009},
      'wind': {'speed': 5.5},
      'visibility': 8000,
      'weather': [{'main': 'Haze', 'description': 'haze and warm sunshine', 'icon': '50d'}],
      'dt': 1711950000,
      'uvi': 8.1,
    },
    'karachi': {
      'name': 'Karachi',
      'sys': {'country': 'PK', 'sunrise': 1711938000, 'sunset': 1711982500},
      'main': {'temp': 30.5, 'feels_like': 33.0, 'temp_min': 27.0, 'temp_max': 32.0, 'humidity': 70, 'pressure': 1010},
      'wind': {'speed': 6.8},
      'visibility': 10000,
      'weather': [{'main': 'Clouds', 'description': 'scattered clouds with sea breeze', 'icon': '03d'}],
      'dt': 1711950000,
      'uvi': 7.5,
    },
    'peshawar': {
      'name': 'Peshawar',
      'sys': {'country': 'PK', 'sunrise': 1711937200, 'sunset': 1711982200},
      'main': {'temp': 28.0, 'feels_like': 28.5, 'temp_min': 23.0, 'temp_max': 30.0, 'humidity': 40, 'pressure': 1014},
      'wind': {'speed': 3.8},
      'visibility': 9000,
      'weather': [{'main': 'Sunny', 'description': 'sunny and pleasant', 'icon': '01d'}],
      'dt': 1711950000,
      'uvi': 6.8,
    },
    'dubai': {
      'name': 'Dubai',
      'sys': {'country': 'AE', 'sunrise': 1711934000, 'sunset': 1711978000},
      'main': {'temp': 35.0, 'feels_like': 38.0, 'temp_min': 30.0, 'temp_max': 37.0, 'humidity': 50, 'pressure': 1008},
      'wind': {'speed': 7.1},
      'visibility': 10000,
      'weather': [{'main': 'Sunny', 'description': 'bright and sunny', 'icon': '01d'}],
      'dt': 1711950000,
      'uvi': 9.2,
    },
    'london': {
      'name': 'London',
      'sys': {'country': 'GB', 'sunrise': 1711950000, 'sunset': 1711995000},
      'main': {'temp': 12.0, 'feels_like': 11.0, 'temp_min': 9.0, 'temp_max': 14.0, 'humidity': 78, 'pressure': 1020},
      'wind': {'speed': 5.1},
      'visibility': 7000,
      'weather': [{'main': 'Rain', 'description': 'light rain showers', 'icon': '10d'}],
      'dt': 1711950000,
      'uvi': 3.1,
    },
  };

  @override
  Future<WeatherModel> getCurrentWeather(String city) async {
    await Future.delayed(const Duration(milliseconds: 1200));
    final normalized = city.trim().toLowerCase();
    
    if (normalized == 'error' || !_mockDatabase.containsKey(normalized)) {
      if (normalized == 'error') {
        throw Exception('Simulated network error for city: $city');
      }
      // Return dynamic mock data for any unknown city so search works seamlessly
      return WeatherModel(
        cityName: city,
        country: 'INT',
        temperature: 22.0,
        feelsLike: 22.5,
        tempMin: 18.0,
        tempMax: 25.0,
        humidity: 60,
        windSpeed: 4.5,
        pressure: 1013,
        visibility: 10000,
        uvi: 5.0,
        condition: 'Clouds',
        description: 'scattered clouds',
        iconCode: '03d',
        sunrise: DateTime.now().subtract(const Duration(hours: 6)),
        sunset: DateTime.now().add(const Duration(hours: 6)),
        dateTime: DateTime.now(),
      );
    }

    return WeatherModel.fromJson(_mockDatabase[normalized]!);
  }

  @override
  Future<List<ForecastModel>> getHourlyForecast(String city) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    final now = DateTime.now();
    List<ForecastModel> hourly = [];
    
    final conditions = ['Sunny', 'Clouds', 'Sunny', 'Clear', 'Rain', 'Clouds', 'Clear', 'Sunny'];
    final temps = [24.0, 25.0, 26.0, 25.5, 23.0, 21.5, 20.0, 19.5];

    for (int i = 0; i < 24; i++) {
      final hourTime = now.add(Duration(hours: i));
      final condIndex = i % conditions.length;
      hourly.add(
        ForecastModel(
          dateTime: hourTime,
          temperature: temps[i % temps.length],
          tempMin: temps[i % temps.length] - 2,
          tempMax: temps[i % temps.length] + 2,
          condition: conditions[condIndex],
          description: conditions[condIndex].toLowerCase() == 'rain' ? 'light rain' : 'clear sky',
          iconCode: conditions[condIndex].toLowerCase() == 'rain' ? '10d' : '01d',
          humidity: 50 + (i % 20),
          windSpeed: 3.0 + (i % 3),
          pressure: 1012,
          pop: conditions[condIndex].toLowerCase() == 'rain' ? 0.8 : 0.1,
        ),
      );
    }
    return hourly;
  }

  @override
  Future<List<ForecastModel>> getDailyForecast(String city) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    final now = DateTime.now();
    List<ForecastModel> daily = [];
    
    final conditions = ['Sunny', 'Clouds', 'Rain', 'Sunny', 'Clear', 'Thunderstorm', 'Clouds'];
    final minTemps = [18.0, 17.5, 15.0, 19.0, 20.0, 16.0, 17.0];
    final maxTemps = [27.0, 25.0, 21.0, 28.0, 30.0, 23.0, 26.0];

    for (int i = 0; i < 7; i++) {
      final dayTime = now.add(Duration(days: i));
      daily.add(
        ForecastModel(
          dateTime: dayTime,
          temperature: (minTemps[i] + maxTemps[i]) / 2,
          tempMin: minTemps[i],
          tempMax: maxTemps[i],
          condition: conditions[i],
          description: conditions[i].toLowerCase(),
          iconCode: conditions[i].toLowerCase() == 'rain' ? '10d' : (conditions[i].toLowerCase() == 'thunderstorm' ? '11d' : '01d'),
          humidity: 55 + (i * 3) % 25,
          windSpeed: 4.0 + (i % 3),
          pressure: 1013,
          pop: conditions[i].toLowerCase() == 'rain' ? 0.9 : 0.2,
        ),
      );
    }
    return daily;
  }
}
