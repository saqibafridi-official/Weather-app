import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/forecast_model.dart';
import '../providers/settings_provider.dart';
import '../utils/weather_icons.dart';

class ForecastDetailScreen extends StatelessWidget {
  final ForecastModel forecast;

  const ForecastDetailScreen({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final temp = WeatherUtils.convertTemp(forecast.temperature, settings.isFahrenheit);
    final minTemp = WeatherUtils.convertTemp(forecast.tempMin, settings.isFahrenheit);
    final maxTemp = WeatherUtils.convertTemp(forecast.tempMax, settings.isFahrenheit);
    final unitSymbol = settings.isFahrenheit ? '°F' : '°C';
    
    final windSpeed = WeatherUtils.convertWind(forecast.windSpeed, settings.isMph);
    final windUnit = settings.isMph ? 'mph' : 'km/h';

    final dateStr = DateFormat('EEEE, MMMM d, yyyy').format(forecast.dateTime);
    final gradientColors = WeatherUtils.getGradientColors(forecast.condition);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                children: [
                  AppBar(
                    title: const Text('Detailed Forecast', style: TextStyle(color: Colors.white)),
                    iconTheme: const IconThemeData(color: Colors.white),
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Text(
                            dateStr,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  WeatherUtils.getWeatherIcon(forecast.condition),
                                  color: Colors.white,
                                  size: 72,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '${temp.toStringAsFixed(1)}$unitSymbol',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 56,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  forecast.description.toUpperCase(),
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _buildTempBadge('High', '${maxTemp.toStringAsFixed(1)}$unitSymbol', Icons.arrow_upward_rounded),
                                    const SizedBox(width: 20),
                                    _buildTempBadge('Low', '${minTemp.toStringAsFixed(1)}$unitSymbol', Icons.arrow_downward_rounded),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Day Breakdown',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                _buildDetailRow(Icons.water_drop_rounded, 'Humidity', '${forecast.humidity}%'),
                                const Divider(color: Colors.white24, height: 24),
                                _buildDetailRow(Icons.air_rounded, 'Wind Speed', '${windSpeed.toStringAsFixed(1)} $windUnit'),
                                const Divider(color: Colors.white24, height: 24),
                                _buildDetailRow(Icons.speed_rounded, 'Pressure', '${forecast.pressure} hPa'),
                                const Divider(color: Colors.white24, height: 24),
                                _buildDetailRow(Icons.grain_rounded, 'Precipitation Prob.', '${(forecast.pop * 100).toStringAsFixed(0)}%'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTempBadge(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12)),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white70, size: 20),
            const SizedBox(width: 12),
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 16)),
          ],
        ),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
