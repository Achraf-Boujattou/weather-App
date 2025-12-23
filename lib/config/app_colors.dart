import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Couleurs de l'application - Palette Claire et Élégante
/// 
/// Design moderne avec tons pastels et clairs
class AppColors {
  // ==================== Mode Clair - Palette Pastel ====================
  
  // Dégradés principaux - Tons doux et clairs
  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF6DD5FA), // Cyan clair
      Color(0xFFFFFFFF), // Blanc
    ],
  );

  static const secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFEAC5E), // Orange pastel
      Color(0xFFC779D0), // Violet clair
    ],
  );

  static const warmGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFE985), // Jaune pastel
      Color(0xFFFA742B), // Orange doux
    ],
  );

  static const coolGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFa8edea), // Cyan pastel
      Color(0xFFfed6e3), // Rose pastel
    ],
  );

  static const skyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF87CEEB), // Bleu ciel
      Color(0xFFE0F6FF), // Blanc bleuté
    ],
  );

  // Couleurs primaires - Tons clairs
  static const primary = Color(0xFF6DD5FA); // Cyan clair
  static const primaryLight = Color(0xFFB2EBF2);
  static const primaryDark = Color(0xFF4FC3F7);

  // Couleurs secondaires - Tons pastel
  static const secondary = Color(0xFFFEAC5E); // Orange pastel
  static const secondaryLight = Color(0xFFFFCCBC);
  static const secondaryDark = Color(0xFFFF9A76);

  // Couleurs de surface et fond - Très claires
  static const background = Color(0xFFFAFBFC); // Blanc cassé
  static const surface = Colors.white;
  static const surfaceVariant = Color(0xFFF5F7FA);

  // Couleurs de texte - Douces
  static const textPrimary = Color(0xFF37474F); // Gris bleuté foncé
  static const textSecondary = Color(0xFF78909C);
  static const textTertiary = Color(0xFFB0BEC5);

  // Couleurs sémantiques - Pastels
  static const success = Color(0xFF81C784); // Vert pastel
  static const error = Color(0xFFEF9A9A); // Rouge pastel
  static const warning = Color(0xFFFFB74D); // Orange pastel
  static const info = Color(0xFF64B5F6); // Bleu pastel

  // ==================== Dégradés Météo - Tons Clairs ====================
  
  // Dégradés selon la température
  static const hotGradient = LinearGradient(
    colors: [Color(0xFFFFE985), Color(0xFFFA742B)], // Jaune-Orange pastel
  );

  static const coldGradient = LinearGradient(
    colors: [Color(0xFFB2EBF2), Color(0xFFE0F2F1)], // Bleu glacier clair
  );

  static const mildGradient = LinearGradient(
    colors: [Color(0xFFA5D6A7), Color(0xFFCFD8DC)], // Vert-Gris pastel
  );

  // Couleurs par condition météo - Douces
  static const sunnyColor = Color(0xFFFFD54F); // Jaune doux
  static const cloudyColor = Color(0xFFB0BEC5); // Gris clair
  static const rainyColor = Color(0xFF90CAF9); // Bleu clair
  static const snowyColor = Color(0xFFE1F5FE); // Bleu glacier très clair

  // ==================== Effets Glassmorphism Clairs ====================
  
  static const glassLight = Color(0x50FFFFFF); // Blanc semi-transparent
  static const glassDark = Color(0x10000000); // Noir très léger
  static const glassBorder = Color(0x40FFFFFF); // Bordure blanche douce

  // ==================== Mode Sombre (Optionnel) ====================
  
  static const darkBackground = Color(0xFF263238);
  static const darkSurface = Color(0xFF37474F);
  static const darkSurfaceVariant = Color(0xFF455A64);

  static const darkTextPrimary = Color(0xFFECEFF1);
  static const darkTextSecondary = Color(0xFFCFD8DC);
  static const darkTextTertiary = Color(0xFFB0BEC5);

  // ==================== Méthodes utilitaires ====================
  
  /// Retourne un dégradé clair basé sur la température
  static LinearGradient getTemperatureGradient(double temperature) {
    if (temperature >= 25) {
      return hotGradient;
    } else if (temperature <= 10) {
      return coldGradient;
    } else {
      return mildGradient;
    }
  }

  /// Retourne une couleur douce basée sur la condition météo
  static Color getWeatherColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
      case 'sunny':
        return sunnyColor;
      case 'clouds':
      case 'cloudy':
        return cloudyColor;
      case 'rain':
      case 'drizzle':
        return rainyColor;
      case 'snow':
        return snowyColor;
      default:
        return primary;
    }
  }
}
