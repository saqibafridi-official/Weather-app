import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              const Text(
                'Units & Measurements',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.thermostat_rounded),
                      title: const Text('Fahrenheit (°F)'),
                      subtitle: Text(settings.isFahrenheit ? 'Currently using °F' : 'Currently using °C'),
                      value: settings.isFahrenheit,
                      onChanged: (val) => settings.toggleTempUnit(val),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.air_rounded),
                      title: const Text('Wind Speed in mph'),
                      subtitle: Text(settings.isMph ? 'Currently using mph' : 'Currently using km/h'),
                      value: settings.isMph,
                      onChanged: (val) => settings.toggleWindUnit(val),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Appearance',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    children: [
                      _buildThemeOption(settings, 'System Default', ThemeMode.system),
                      const Divider(height: 1),
                      _buildThemeOption(settings, 'Light Theme', ThemeMode.light),
                      const Divider(height: 1),
                      _buildThemeOption(settings, 'Dark Theme', ThemeMode.dark),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'About App',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SkyPulse Weather App',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text('Version 1.0.0'),
                      SizedBox(height: 8),
                      Text(
                        'A production-quality weather companion built with Flutter, Provider, and Material 3. Designed for seamless API integration with OpenWeatherMap.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeOption(SettingsProvider settings, String label, ThemeMode mode) {
    final isSelected = settings.themeMode == mode;
    return ListTile(
      title: Text(label),
      trailing: isSelected ? const Icon(Icons.check_rounded, color: Colors.blueAccent) : null,
      onTap: () => settings.setThemeMode(mode),
    );
  }
}
