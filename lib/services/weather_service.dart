import '../models/weather_model.dart';
import '../models/forecast_model.dart';

abstract class WeatherService {
  Future<WeatherModel> getCurrentWeather(String city);
  Future<List<ForecastModel>> getHourlyForecast(String city);
  Future<List<ForecastModel>> getDailyForecast(String city);
}
