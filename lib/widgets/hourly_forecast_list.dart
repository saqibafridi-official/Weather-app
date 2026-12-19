import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/forecast_model.dart';
import '../providers/settings_provider.dart';
import '../utils/weather_icons.dart';

class HourlyForecastList extends StatelessWidget {
  final List<ForecastModel> hourlyForecast;

  const HourlyForecastList({super.key, required this.hourlyForecast});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hourly Forecast',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hourlyForecast.length,
            itemBuilder: (context, index) {
              final item = hourlyForecast[index];
              final temp = WeatherUtils.convertTemp(item.temperature, settings.isFahrenheit);
              final unitSymbol = settings.isFahrenheit ? '°F' : '°C';
              final timeString = index == 0 ? 'Now' : DateFormat('ha').format(item.dateTime);

              return Container(
                width: 80,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                decoration: BoxDecoration(
                  color: index == 0 ? Colors.white.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: index == 0 ? Colors.white.withValues(alpha: 0.5) : Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      timeString,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      WeatherUtils.getWeatherIcon(item.condition),
                      color: Colors.white,
                      size: 28,
                    ),
                    Text(
                      '${temp.toStringAsFixed(0)}$unitSymbol',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
