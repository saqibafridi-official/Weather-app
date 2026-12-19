import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/weather_model.dart';
import '../providers/settings_provider.dart';
import '../utils/weather_icons.dart';

class WeatherInfoGrid extends StatelessWidget {
  final WeatherModel weather;

  const WeatherInfoGrid({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final feelsLike = WeatherUtils.convertTemp(weather.feelsLike, settings.isFahrenheit);
    final tempUnit = settings.isFahrenheit ? '°F' : '°C';
    
    final windSpeed = WeatherUtils.convertWind(weather.windSpeed, settings.isMph);
    final windUnit = settings.isMph ? 'mph' : 'km/h';

    final sunriseStr = DateFormat('jm').format(weather.sunrise);
    final sunsetStr = DateFormat('jm').format(weather.sunset);
    final uvStr = weather.uvi != null ? weather.uvi!.toStringAsFixed(1) : 'N/A';

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      mainAxisExtent: 105,
      children: [
        _buildInfoCard('FEELS LIKE', '${feelsLike.toStringAsFixed(1)}$tempUnit', Icons.thermostat_rounded),
        _buildInfoCard('HUMIDITY', '${weather.humidity}%', Icons.water_drop_rounded),
        _buildInfoCard('WIND SPEED', '${windSpeed.toStringAsFixed(1)} $windUnit', Icons.air_rounded),
        _buildInfoCard('PRESSURE', '${weather.pressure} hPa', Icons.speed_rounded),
        _buildInfoCard('VISIBILITY', '${(weather.visibility / 1000).toStringAsFixed(1)} km', Icons.visibility_rounded),
        _buildInfoCard('UV INDEX', uvStr, Icons.wb_sunny_rounded),
        _buildInfoCard('SUNRISE', sunriseStr, Icons.wb_twilight_rounded),
        _buildInfoCard('SUNSET', sunsetStr, Icons.nights_stay_rounded),
      ],
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white70, size: 16),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
