import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city_image_model.dart';
import 'api_keys.dart';

/// Service pour récupérer des images de ville depuis l'API Pexels
/// 
/// API gratuite avec 200 requêtes/heure
class PexelsService {
  static const String _baseUrl = 'https://api.pexels.com/v1';
  
  /// Recherche des images pour une ville
  /// 
  /// [cityName] : Nom de la ville à rechercher
  /// [perPage] : Nombre d'images à récupérer (max 80)
  /// 
  /// Retourne une liste de [CityImageModel]
  Future<List<CityImageModel>> searchCityImages(
    String cityName, {
    int perPage = 10,
  }) async {
    // Liste des villes pour lesquelles nous garantissons de bonnes images
    final majorCities = {
      'paris': 'paris eiffel tower france',
      'london': 'london big ben tower bridge',
      'tokyo': 'tokyo tower shibuya japan',
      'new york': 'new york manhattan skyline',
      'dubai': 'dubai burj khalifa skyline',
      'rome': 'rome colosseum italy',
      'roma': 'rome colosseum italy',
      'barcelona': 'barcelona sagrada familia spain',
      'madrid': 'madrid royal palace spain',
      'casablanca': 'casablanca hassan mosque morocco',
      'rabat': 'rabat morocco tower hassan',
      'marrakech': 'marrakech morocco koutoubia',
      'amsterdam': 'amsterdam canals netherlands',
      'berlin': 'berlin brandenburg gate',
      'munich': 'munich germany architecture',
      'vienna': 'vienna austria schonbrunn',
      'prague': 'prague czech republic castle',
      'istanbul': 'istanbul turkey hagia sophia',
      'athens': 'athens greece parthenon',
      'lisbon': 'lisbon portugal tower belem',
      'moscow': 'moscow russia kremlin',
      'singapore': 'singapore marina bay',
      'hong kong': 'hong kong skyline victoria',
      'sydney': 'sydney opera house australia',
      'melbourne': 'melbourne australia',
      'los angeles': 'los angeles hollywood california',
      'san francisco': 'san francisco golden gate',
      'chicago': 'chicago skyline illinois',
      'miami': 'miami beach florida',
      'las vegas': 'las vegas strip nevada',
    };

    final cityLower = cityName.toLowerCase();
    
    // Vérifier si la ville est dans notre liste
    if (!majorCities.containsKey(cityLower)) {
      // Pour les villes non répertoriées, retourner une liste vide
      // plutôt que des images potentiellement incorrectes
      return [];
    }

    // Vérifier que la clé API est configurée
    if (!ApiKeys.isPexelsConfigured) {
      return [];
    }

    // Utiliser les termes de recherche optimisés
    final searchTerms = majorCities[cityLower]!;
    final query = Uri.encodeComponent(searchTerms);
    final url = Uri.parse('$_baseUrl/search?query=$query&per_page=$perPage&orientation=landscape');

    try {
      // Effectuer la requête HTTP avec l'API key dans les headers
      final response = await http.get(
        url,
        headers: {
          'Authorization': ApiKeys.pexelsApiKey,
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        final photos = jsonData['photos'] as List<dynamic>;
        
        // Convertir les photos en modèles
        return photos
            .map((photo) => CityImageModel.fromJson(photo as Map<String, dynamic>))
            .toList();
      } else if (response.statusCode == 401) {
        throw Exception('Clé API Pexels invalide. Veuillez vérifier votre clé.');
      } else if (response.statusCode == 429) {
        throw Exception('Limite de requêtes Pexels atteinte. Veuillez réessayer plus tard.');
      } else {
        throw Exception('Erreur lors de la récupération des images: ${response.statusCode}');
      }
    } on http.ClientException {
      throw Exception('Erreur de connexion. Vérifiez votre connexion internet.');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Erreur inattendue: ${e.toString()}');
    }
  }

  /// Récupère une image aléatoire pour une ville
  Future<CityImageModel?> getRandomCityImage(String cityName) async {
    try {
      final images = await searchCityImages(cityName, perPage: 5);
      if (images.isEmpty) return null;
      
      // Retourner la première image (Pexels retourne déjà des résultats pertinents)
      return images.first;
    } catch (e) {
      // En cas d'erreur, retourner null plutôt que de planter
      return null;
    }
  }
}
