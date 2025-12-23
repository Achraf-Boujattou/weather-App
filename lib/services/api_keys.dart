/// Fichier de configuration pour les clés API
/// 
/// ⚠️ IMPORTANT: Remplacez les valeurs par vos propres clés API
/// 
/// Pour obtenir une clé OpenWeatherMap:
/// 1. Allez sur https://openweathermap.org/api
/// 2. Créez un compte gratuit
/// 3. Générez une clé API dans votre tableau de bord
/// 
/// Note: L'application utilise OpenStreetMap pour les cartes,
/// qui est gratuit et ne nécessite pas de clé API.
class ApiKeys {
  // Remplacez cette valeur par votre clé API OpenWeatherMap
  static const String openWeatherMapKey = '1be2f2eeb1ef7fcaae23d0df9a305de3';
  
  // Remplacez cette valeur par votre clé API Pexels
  // Pour obtenir une clé gratuite : https://www.pexels.com/api/
  static const String pexelsApiKey = 'oHC70LWYJG0kKmtuBw3PCWFF6T5UaL7T7llqoT8N3uBgshAAjV7BJNSt';
  
  /// Vérifie si les clés API essentielles sont configurées
  /// (OpenWeatherMap est obligatoire, Pexels est optionnel)
  static bool get areKeysConfigured {
    return openWeatherMapKey != 'VOTRE_CLE_OPENWEATHERMAP_ICI';
  }
  
  /// Vérifie si la clé Pexels est configurée (optionnelle)
  static bool get isPexelsConfigured {
    return pexelsApiKey != 'VOTRE_CLE_PEXELS_ICI';
  }
}



