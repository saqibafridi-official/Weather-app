import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../utils/constants.dart';
import 'weather_service.dart';

class ApiWeatherService implements WeatherService {
  final http.Client client;

  ApiWeatherService({http.Client? client}) : client = client ?? http.Client();

  Uri _buildUri(String endpoint, String city) {
    return Uri.parse('${AppConstants.baseUrl}/$endpoint').replace(
      queryParameters: {
        'q': city,
        'units': 'metric',
        'appid': AppConstants.apiKey,
      },
    );
  }

  Future<http.Response> _get(Uri url) async {
    try {
      final response = await client.get(url).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        return response;
      } else if (response.statusCode == 404) {
        throw Exception('City not found');
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key');
      } else {
        throw Exception('Failed to load weather data (${response.statusCode})');
      }
    } on SocketException {
      throw Exception('Check your internet connection');
    } on TimeoutException {
      throw Exception('Check your internet connection');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Check your internet connection');
    }
  }

  @override
  Future<WeatherModel> getCurrentWeather(String city) async {
    final url = _buildUri('weather', city);
    final response = await _get(url);
    final data = jsonDecode(response.body);
    return WeatherModel.fromJson(data);
  }

  @override
  Future<List<ForecastModel>> getHourlyForecast(String city) async {
    final url = _buildUri('forecast', city);
    final response = await _get(url);
    final data = jsonDecode(response.body);
    final list = data['list'] as List;
    // Free plan gives 3-hour steps for 5 days (40 items). First 8 items = next 24 hours.
    return list.take(8).map((item) => ForecastModel.fromJson(item)).toList();
  }

  @override
  Future<List<ForecastModel>> getDailyForecast(String city) async {
    final url = _buildUri('forecast', city);
    final response = await _get(url);
    final data = jsonDecode(response.body);
    final list = data['list'] as List;

    // Group forecast items by calendar day (yyyy-MM-dd)
    final Map<String, List<dynamic>> groupedByDay = {};
    for (var item in list) {
      final dt = DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000, isUtc: true).toLocal();
      final dateKey = '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
      groupedByDay.putIfAbsent(dateKey, () => []).add(item);
    }

    List<ForecastModel> dailyList = [];
    groupedByDay.forEach((dateKey, items) {
      double sumTemp = 0;
      double minTemp = double.infinity;
      double maxTemp = double.negativeInfinity;
      int maxHumidity = 0;
      double maxWind = 0;
      int pressure = 1013;
      double maxPop = 0;
      
      var representativeItem = items.first;

      for (var item in items) {
        final main = item['main'] ?? {};
        final temp = (main['temp'] ?? 0.0).toDouble();
        final tMin = (main['temp_min'] ?? temp).toDouble();
        final tMax = (main['temp_max'] ?? temp).toDouble();
        sumTemp += temp;
        if (tMin < minTemp) minTemp = tMin;
        if (tMax > maxTemp) maxTemp = tMax;

        final hum = main['humidity'] ?? 50;
        if (hum > maxHumidity) maxHumidity = hum;

        final wind = (item['wind']?['speed'] ?? 0.0).toDouble();
        if (wind > maxWind) maxWind = wind;

        pressure = main['pressure'] ?? 1013;
        final pop = (item['pop'] ?? 0.0).toDouble();
        if (pop > maxPop) maxPop = pop;
      }

      final avgTemp = sumTemp / items.length;
      final parsedRep = ForecastModel.fromJson(representativeItem);

      dailyList.add(
        ForecastModel(
          dateTime: parsedRep.dateTime,
          temperature: avgTemp,
          tempMin: minTemp == double.infinity ? avgTemp - 2 : minTemp,
          tempMax: maxTemp == double.negativeInfinity ? avgTemp + 2 : maxTemp,
          condition: parsedRep.condition,
          description: parsedRep.description,
          iconCode: parsedRep.iconCode,
          humidity: maxHumidity,
          windSpeed: maxWind,
          pressure: pressure,
          pop: maxPop,
        ),
      );
    });

    // Return up to 5 days
    return dailyList.take(5).toList();
  }
}
