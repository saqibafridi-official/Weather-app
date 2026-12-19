import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../utils/constants.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _selectCity(String city) {
    if (city.trim().isEmpty) return;
    context.read<WeatherProvider>().fetchWeatherData(city);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();
    
    final allAvailable = {
      ...AppConstants.defaultCities,
      ...weatherProvider.recentSearches,
      ...weatherProvider.favoriteCities,
    }.toList();

    final filteredCities = allAvailable
        .where((city) => city.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Search City', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _query = val),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search city (e.g. Islamabad, London)...',
                    hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                    prefixIcon: const Icon(Icons.search_rounded, color: Colors.white70),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, color: Colors.white70),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.1),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (val) {
                    if (val.trim().isNotEmpty) _selectCity(val);
                  },
                ),
                const SizedBox(height: 20),

                if (_query.isNotEmpty && !filteredCities.any((c) => c.toLowerCase() == _query.toLowerCase()))
                  ListTile(
                    tileColor: Colors.white.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    leading: const Icon(Icons.add_location_rounded, color: Colors.blueAccent),
                    title: Text('Search for "$_query"', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white70, size: 16),
                    onTap: () => _selectCity(_query),
                  ),

                const SizedBox(height: 10),

                if (weatherProvider.favoriteCities.isNotEmpty && _query.isEmpty) ...[
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Favorite Cities',
                      style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: weatherProvider.favoriteCities.map((city) {
                      return Chip(
                        backgroundColor: Colors.amber.withValues(alpha: 0.2),
                        label: Text(city, style: const TextStyle(color: Colors.white)),
                        deleteIcon: const Icon(Icons.star, color: Colors.amber, size: 18),
                        onDeleted: () => weatherProvider.toggleFavorite(city),
                        avatar: const Icon(Icons.location_city_rounded, color: Colors.amber, size: 16),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                ],

                if (weatherProvider.recentSearches.isNotEmpty && _query.isEmpty) ...[
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Searches',
                        style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],

                Expanded(
                  child: filteredCities.isEmpty && _query.isNotEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.search_off_rounded, color: Colors.white54, size: 64),
                              const SizedBox(height: 16),
                              Text(
                                'No cities found for "$_query"',
                                style: const TextStyle(color: Colors.white70, fontSize: 16),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () => _selectCity(_query),
                                child: Text('Search "$_query" anyway'),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredCities.length,
                          itemBuilder: (context, index) {
                            final city = filteredCities[index];
                            final isFav = weatherProvider.isFavorite(city);

                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: const Icon(Icons.location_on_rounded, color: Colors.blueAccent),
                                title: Text(city, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                                trailing: IconButton(
                                  icon: Icon(
                                    isFav ? Icons.star_rounded : Icons.star_border_rounded,
                                    color: isFav ? Colors.amber : Colors.white60,
                                  ),
                                  onPressed: () => weatherProvider.toggleFavorite(city),
                                ),
                                onTap: () => _selectCity(city),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
