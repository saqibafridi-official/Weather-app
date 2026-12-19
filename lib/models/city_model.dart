class CityModel {
  final String name;
  final String country;
  final double latitude;
  final double longitude;
  bool isFavorite;

  CityModel({
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'country': country,
        'lat': latitude,
        'lon': longitude,
        'isFavorite': isFavorite,
      };

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
        name: json['name'] ?? '',
        country: json['country'] ?? '',
        latitude: (json['lat'] ?? 0.0).toDouble(),
        longitude: (json['lon'] ?? 0.0).toDouble(),
        isFavorite: json['isFavorite'] ?? false,
      );
}
