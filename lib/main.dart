import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'config/app_theme.dart';

/// Point d'entrée de l'application Flutter Météo
/// 
/// Application moderne avec système de design complet,
/// intégration Google Fonts et support du mode sombre
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Météo App',
      debugShowCheckedModeBanner: false,
      
      // Thèmes modernes avec Google Fonts
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Suit le thème système
      
      // Écran d'accueil
      home: const HomeScreen(),
    );
  }
}
