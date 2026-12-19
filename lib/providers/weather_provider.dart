import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../services/weather_service.dart';
import '../utils/constants.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherService _weatherService;

  WeatherModel? _currentWeather;
  List<ForecastModel> _hourlyForecast = [];
  List<ForecastModel> _dailyForecast = [];
  
  bool _isLoading = false;
  String? _errorMessage;

  List<String> _recentSearches = [];
  List<String> _favoriteCities = [];
  String _selectedCity = 'Islamabad';

  WeatherModel? get currentWeather => _currentWeather;
  List<ForecastModel> get hourlyForecast => _hourlyForecast;
  List<ForecastModel> get dailyForecast => _dailyForecast;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<String> get recentSearches => _recentSearches;
  List<String> get favoriteCities => _favoriteCities;
  String get selectedCity => _selectedCity;

  WeatherProvider(this._weatherService) {
    _initData();
  }

  Future<void> _initData() async {
    final prefs = await SharedPreferences.getInstance();
    _recentSearches = prefs.getStringList(AppConstants.keyRecentSearches) ?? ['Islamabad', 'Lahore', 'Karachi'];
    _favoriteCities = prefs.getStringList(AppConstants.keyFavoriteCities) ?? ['Islamabad', 'Dubai'];
    _selectedCity = prefs.getString(AppConstants.keyLastCity) ?? 'Islamabad';
    
    await fetchWeatherData(_selectedCity);
  }

  Future<void> fetchWeatherData(String city) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedCity = city;
      _currentWeather = await _weatherService.getCurrentWeather(city);
      _hourlyForecast = await _weatherService.getHourlyForecast(city);
      _dailyForecast = await _weatherService.getDailyForecast(city);
      
      _addToRecentSearches(city);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.keyLastCity, city);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
    }
  }

  Future<void> refreshWeather() async {
    await fetchWeatherData(_selectedCity);
  }

  void _addToRecentSearches(String city) {
    if (!_recentSearches.any((c) => c.toLowerCase() == city.toLowerCase())) {
      _recentSearches.insert(0, city);
      if (_recentSearches.length > 10) {
        _recentSearches.removeLast();
      }
      _saveRecentSearches();
    } else {
      _recentSearches.removeWhere((c) => c.toLowerCase() == city.toLowerCase());
      _recentSearches.insert(0, city);
      _saveRecentSearches();
    }
  }

  Future<void> _saveRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(AppConstants.keyRecentSearches, _recentSearches);
  }

  bool isFavorite(String city) {
    return _favoriteCities.any((c) => c.toLowerCase() == city.toLowerCase());
  }

  Future<void> toggleFavorite(String city) async {
    if (isFavorite(city)) {
      _favoriteCities.removeWhere((c) => c.toLowerCase() == city.toLowerCase());
    } else {
      _favoriteCities.add(city);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(AppConstants.keyFavoriteCities, _favoriteCities);
    notifyListeners();
  }

  Future<void> removeRecentSearch(String city) async {
    _recentSearches.remove(city);
    _saveRecentSearches();
    notifyListeners();
  }
}
