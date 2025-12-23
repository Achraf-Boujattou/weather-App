/// Modèle de données pour les informations de ville
/// 
/// Représente les informations contextuelles d'une ville
class CityInfoModel {
  final String name;
  final String country;
  final String description;
  final int? population;
  final List<String> landmarks;
  final String? wikipediaUrl;
  final double? latitude;
  final double? longitude;

  CityInfoModel({
    required this.name,
    required this.country,
    required this.description,
    this.population,
    this.landmarks = const [],
    this.wikipediaUrl,
    this.latitude,
    this.longitude,
  });

  /// Constructeur depuis un JSON
  factory CityInfoModel.fromJson(Map<String, dynamic> json) {
    return CityInfoModel(
      name: json['name'] ?? 'Inconnu',
      country: json['country'] ?? '',
      description: json['description'] ?? 'Aucune description disponible.',
      population: json['population'],
      landmarks: json['landmarks'] != null
          ? List<String>.from(json['landmarks'])
          : [],
      wikipediaUrl: json['wikipedia_url'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }

  /// Convertir en Map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
      'description': description,
      'population': population,
      'landmarks': landmarks,
      'wikipedia_url': wikipediaUrl,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  /// Obtenir une description formatée de la population
  String get formattedPopulation {
    if (population == null) return 'Non disponible';
    if (population! >= 1000000) {
      return '${(population! / 1000000).toStringAsFixed(1)} M habitants';
    } else if (population! >= 1000) {
      return '${(population! / 1000).toStringAsFixed(0)} K habitants';
    }
    return '$population habitants';
  }

  /// Vérifier si des informations sont disponibles
  bool get hasInfo {
    return description.isNotEmpty || landmarks.isNotEmpty || population != null;
  }
}
