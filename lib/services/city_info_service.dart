import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city_info_model.dart';

/// Service pour récupérer des informations sur les villes
/// 
/// Utilise OpenStreetMap Nominatim pour le géocodage inversé
/// et obtenir le pays réel de la ville
class CityInfoService {
  static const String _nominatimBaseUrl = 'https://nominatim.openstreetmap.org';
  
  /// Récupère les informations d'une ville via ses coordonnées
  /// 
  /// [cityName] : Nom de la ville
  /// [latitude] : Latitude (optionnelle)
  /// [longitude] : Longitude (optionnelle)
  /// 
  /// Retourne un [CityInfoModel] avec données réelles
  Future<CityInfoModel?> getCityInfo(
    String cityName, {
    double? latitude,
    double? longitude,
  }) async {
    try {
      String country = 'Inconnu';
      
      // Si on a les coordonnées, utiliser le géocodage inversé pour le pays
      if (latitude != null && longitude != null) {
        country = await _getCountryFromCoordinates(latitude, longitude);
      }
      
      // Obtenir des informations supplémentaires via recherche
      final details = await _searchCityDetails(cityName);
      
      return CityInfoModel(
        name: cityName,
        country: country,
        description: details['description'] ?? _getGenericDescription(cityName, country),
        population: details['population'],
        landmarks: details['landmarks'] ?? [],
        latitude: latitude,
        longitude: longitude,
      );
    } catch (e) {
      // En cas d'erreur, retourner info basique
      return CityInfoModel(
        name: cityName,
        country: 'Inconnu',
        description: 'Ville située quelque part dans le monde.',
        latitude: latitude,
        longitude: longitude,
      );
    }
  }
  
  /// Récupère le pays à partir des coordonnées GPS
  Future<String> _getCountryFromCoordinates(double lat, double lon) async {
    try {
      final url = Uri.parse(
        '$_nominatimBaseUrl/reverse?format=json&lat=$lat&lon=$lon&zoom=10&addressdetails=1'
      );
      
      final response = await http.get(
        url,
        headers: {
          'User-Agent': 'FlutterWeatherApp/1.0',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final address = data['address'];
        
        // Extraire le pays
        return address['country'] ?? 'Inconnu';
      }
    } catch (e) {
      print('Erreur géocodage inversé: $e');
    }
    
    return 'Inconnu';
  }
  
  /// Recherche des détails sur une ville
  Future<Map<String, dynamic>> _searchCityDetails(String cityName) async {
    try {
      final url = Uri.parse(
        '$_nominatimBaseUrl/search?q=$cityName&format=json&limit=1&addressdetails=1'
      );
      
      final response = await http.get(
        url,
        headers: {
          'User-Agent': 'FlutterWeatherApp/1.0',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data.isNotEmpty) {
          final place = data[0];
          final displayName = place['display_name'] ?? '';
          
          return {
            'display_name': displayName,
            'population': null, // Nominatim ne fournit pas toujours la population
          };
        }
      }
    } catch (e) {
      print('Erreur recherche ville: $e');
    }
    
    return {};
  }
  
  /// Génère une description générique basée sur le nom et pays
  String _getGenericDescription(String cityName, String country) {
    if (country == 'Inconnu') {
      return 'Cette ville est située quelque part dans le monde. '
          'Malheureusement, nous n\'avons pas encore d\'informations détaillées à son sujet.';
    }
    
    // Descriptions personnalisées selon certains pays
    final descriptions = {
      'France': 'ville française',
      'United States': 'ville américaine',
      'United Kingdom': 'ville britannique',
      'Morocco': 'ville marocaine',
      'Maroc': 'ville marocaine',
      'Spain': 'ville espagnole',
      'Espagne': 'ville espagnole',
      'Italy': 'ville italienne',
      'Italie': 'ville italienne',
      'Japan': 'ville japonaise',
      'Japon': 'ville japonaise',
      'United Arab Emirates': 'ville des Émirats arabes unis',
    };
    
    final adjective = descriptions[country] ?? 'ville de $country';
    
    return '$cityName est une $adjective. '
        'Cette destination offre une expérience unique avec sa culture locale, '
        'son architecture et ses traditions. '
        'Consultez des guides touristiques pour en découvrir les points d\'intérêt.';
  }
  
  /// Vérifie si des informations détaillées sont disponibles pour une ville
  Future<bool> hasCityInfo(String cityName) async {
    // Toujours vrai car on génère au minimum une info basique
    return true;
  }
  
  /// Liste des villes suggérées (grandes métropoles)
  List<String> getAvailableCities() {
    return [
      'Paris',
      'London',
      'Tokyo',
      'New York',
      'Dubai',
      'Rome',
      'Barcelona',
      'Casablanca',
      'Madrid',
    ];
  }
}
