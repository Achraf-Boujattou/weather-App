import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Styles de texte de l'application
/// 
/// Hiérarchie complète avec Google Fonts (Poppins)
class AppTextStyles {
  // Police principale
  static const String _fontFamily = 'Poppins';

  // ==================== Titres (Headings) ====================
  
  static TextStyle h1 = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle h2 = GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle h3 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
  );

  static TextStyle h4 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle h5 = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle h6 = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // ==================== Corps de texte (Body) ====================
  
  static TextStyle bodyLarge = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyMedium = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodySmall = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  // ==================== Labels ====================
  
  static TextStyle labelLarge = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: 0.1,
  );

  static TextStyle labelMedium = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.5,
  );

  static TextStyle labelSmall = GoogleFonts.poppins(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
    letterSpacing: 0.5,
  );

  // ==================== Styles spéciaux ====================
  
  static TextStyle caption = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textTertiary,
    letterSpacing: 0.4,
  );

  static TextStyle overline = GoogleFonts.poppins(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
    letterSpacing: 1.5,
  );

  // Texte de température
  static TextStyle temperature = GoogleFonts.poppins(
    fontSize: 64,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -2,
  );

  static TextStyle temperatureSmall = GoogleFonts.poppins(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -1.5,
  );

  // Texte de bouton
  static TextStyle button = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static TextStyle buttonLarge = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  // ==================== Versions Mode Sombre ====================
  
  static TextStyle h1Dark = h1.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle h2Dark = h2.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle h3Dark = h3.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle h4Dark = h4.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle h5Dark = h5.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle h6Dark = h6.copyWith(color: AppColors.darkTextPrimary);

  static TextStyle bodyLargeDark = bodyLarge.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle bodyMediumDark = bodyMedium.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle bodySmallDark = bodySmall.copyWith(color: AppColors.darkTextSecondary);

  static TextStyle labelLargeDark = labelLarge.copyWith(color: AppColors.darkTextPrimary);
  static TextStyle labelMediumDark = labelMedium.copyWith(color: AppColors.darkTextSecondary);
  static TextStyle labelSmallDark = labelSmall.copyWith(color: AppColors.darkTextTertiary);

  static TextStyle captionDark = caption.copyWith(color: AppColors.darkTextTertiary);
  static TextStyle temperatureDark = temperature.copyWith(color: AppColors.darkTextPrimary);
}
