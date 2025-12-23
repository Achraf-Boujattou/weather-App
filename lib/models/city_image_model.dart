/// Modèle de données pour les images de ville
/// 
/// Représente une image provenant de l'API Pexels
class CityImageModel {
  final int id;
  final String photographer;
  final String photographerUrl;
  final String imageUrl;
  final String thumbnailUrl;
  final String alt;

  CityImageModel({
    required this.id,
    required this.photographer,
    required this.photographerUrl,
    required this.imageUrl,
    required this.thumbnailUrl,
    required this.alt,
  });

  /// Constructeur depuis un JSON Pexels
  factory CityImageModel.fromJson(Map<String, dynamic> json) {
    return CityImageModel(
      id: json['id'] ?? 0,
      photographer: json['photographer'] ?? 'Inconnu',
      photographerUrl: json['photographer_url'] ?? '',
      imageUrl: json['src']['large'] ?? '',
      thumbnailUrl: json['src']['medium'] ?? '',
      alt: json['alt'] ?? '',
    );
  }

  /// Convertir en Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'photographer': photographer,
      'photographer_url': photographerUrl,
      'image_url': imageUrl,
      'thumbnail_url': thumbnailUrl,
      'alt': alt,
    };
  }
}
