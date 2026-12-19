/// Constants for the Weather App including API placeholders and Storage Keys.
class AppConstants {
  static const String apiKey = '4b90fd4b9591fbf601f68a64e5cdd749';
  
  // OpenWeatherMap API Base URL
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';

  // Storage Keys for SharedPreferences
  static const String keyRecentSearches = 'recent_searches';
  static const String keyFavoriteCities = 'favorite_cities';
  static const String keyTempUnit = 'temp_unit'; // 'C' or 'F'
  static const String keyWindUnit = 'wind_unit'; // 'km/h' or 'mph'
  static const String keyThemeMode = 'theme_mode'; // 'light', 'dark', 'system'
  static const String keyLastCity = 'last_city';

  // Default supported mock cities
  static const List<String> defaultCities = [
    'Islamabad',
    'Lahore',
    'Karachi',
    'Peshawar',
    'Dubai',
    'London',
  ];
}
