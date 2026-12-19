import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/hourly_forecast_list.dart';
import '../widgets/daily_forecast_tile.dart';
import '../widgets/weather_info_grid.dart';
import '../widgets/loading_shimmer.dart';
import '../widgets/error_view.dart';
import '../utils/weather_icons.dart';
import 'search_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();
    final weather = weatherProvider.currentWeather;

    final condition = weather?.condition ?? 'Sunny';
    final gradientColors = WeatherUtils.getGradientColors(condition);
    final dateString = DateFormat('EEEE, MMM d, yyyy').format(weather?.dateTime ?? DateTime.now());
    final timeString = DateFormat('jm').format(weather?.dateTime ?? DateTime.now());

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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.search_rounded, color: Colors.white, size: 28),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SearchScreen()),
                            );
                          },
                        ),
                        Column(
                          children: [
                            Text(
                              dateString,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              timeString,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.settings_rounded, color: Colors.white, size: 28),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SettingsScreen()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: weatherProvider.isLoading
                        ? const LoadingShimmer()
                        : weatherProvider.errorMessage != null
                            ? ErrorView(
                                errorMessage: weatherProvider.errorMessage!,
                                onRetry: () => weatherProvider.refreshWeather(),
                              )
                            : weather == null
                                ? const Center(child: Text('No data available', style: TextStyle(color: Colors.white)))
                                : RefreshIndicator(
                                    color: Colors.blue.shade800,
                                    backgroundColor: Colors.white,
                                    onRefresh: () => weatherProvider.refreshWeather(),
                                    child: SingleChildScrollView(
                                      physics: const AlwaysScrollableScrollPhysics(),
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CurrentWeatherCard(weather: weather),
                                          const SizedBox(height: 24),
                                          WeatherInfoGrid(weather: weather),
                                          const SizedBox(height: 24),
                                          HourlyForecastList(hourlyForecast: weatherProvider.hourlyForecast),
                                          const SizedBox(height: 24),
                                          DailyForecastTile(dailyForecast: weatherProvider.dailyForecast),
                                          const SizedBox(height: 24),
                                        ],
                                      ),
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
}
