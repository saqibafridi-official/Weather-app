import 'package:flutter/material.dart';

class WeatherUtils {
  /// Returns appropriate Material Icon for weather condition code or text
  static IconData getWeatherIcon(String condition) {
    final lower = condition.toLowerCase();
    if (lower.contains('sunny') || lower.contains('clear')) {
      return Icons.wb_sunny_rounded;
    } else if (lower.contains('cloud') || lower.contains('overcast')) {
      return Icons.cloud_rounded;
    } else if (lower.contains('rain') || lower.contains('drizzle') || lower.contains('shower')) {
      return Icons.grain_rounded;
    } else if (lower.contains('thunder') || lower.contains('storm')) {
      return Icons.flash_on_rounded;
    } else if (lower.contains('snow') || lower.contains('sleet') || lower.contains('ice')) {
      return Icons.ac_unit_rounded;
    } else if (lower.contains('fog') || lower.contains('mist') || lower.contains('haze')) {
      return Icons.foggy;
    } else if (lower.contains('night')) {
      return Icons.nightlight_round;
    }
    return Icons.wb_sunny_rounded;
  }

  /// Returns background gradient colors based on condition and time of day
  static List<Color> getGradientColors(String condition, {bool isNight = false}) {
    final lower = condition.toLowerCase();
    if (isNight) {
      return [const Color(0xFF1A237E), const Color(0xFF311B92), const Color(0xFF0D47A1)];
    }
    if (lower.contains('sunny') || lower.contains('clear')) {
      return [const Color(0xFF29B6F6), const Color(0xFF0288D1), const Color(0xFF01579B)];
    } else if (lower.contains('cloud')) {
      return [const Color(0xFF78909C), const Color(0xFF546E7A), const Color(0xFF37474F)];
    } else if (lower.contains('rain') || lower.contains('drizzle') || lower.contains('shower')) {
      return [const Color(0xFF455A64), const Color(0xFF37474F), const Color(0xFF263238)];
    } else if (lower.contains('thunder') || lower.contains('storm')) {
      return [const Color(0xFF37474F), const Color(0xFF212121), const Color(0xFF000000)];
    } else if (lower.contains('snow')) {
      return [const Color(0xFF90CAF9), const Color(0xFF64B5F6), const Color(0xFF42A5F5)];
    } else if (lower.contains('fog') || lower.contains('mist')) {
      return [const Color(0xFF90A4AE), const Color(0xFF78909C), const Color(0xFF607D8B)];
    }
    return [const Color(0xFF4FC3F7), const Color(0xFF0288D1), const Color(0xFF01579B)];
  }

  /// Converts Celsius to Fahrenheit if requested
  static double convertTemp(double celsius, bool isFahrenheit) {
    if (isFahrenheit) {
      return (celsius * 9 / 5) + 32;
    }
    return celsius;
  }

  /// Converts km/h to mph if requested
  static double convertWind(double kmh, bool isMph) {
    if (isMph) {
      return kmh * 0.621371;
    }
    return kmh;
  }
}
