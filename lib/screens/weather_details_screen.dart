import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/weather_model.dart';
import '../widgets/glassmorphic_card.dart';
import '../widgets/animated_gradient_background.dart';
import '../config/app_theme.dart';
import '../config/app_colors.dart';
import 'city_info_screen.dart';

/// Écran de détails météorologiques modernisé
/// 
/// Affiche toutes les informations météo de manière détaillée et élégante
class WeatherDetailsScreen extends StatelessWidget {
  final WeatherModel weather;

  const WeatherDetailsScreen({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = AppColors.getTemperatureGradient(weather.temperature);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Détails Météo',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StaticGradientBackground(
        colors: gradient.colors,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Carte principale avec température
                  _buildMainWeatherCard(context)
                      .animate()
                      .fadeIn(duration: 600.ms)
                      .slideY(begin: -0.2, end: 0),

                  const SizedBox(height: AppTheme.spacingLarge),

                  // Informations détaillées
                  _buildDetailCard(
                    context: context,
                    title: 'Informations détaillées',
                    children: [
                      _buildDetailRow(
                        context: context,
                        icon: Icons.thermostat,
                        label: 'Condition',
                        value: weather.mainCondition,
                        color: Colors.orange,
                      ),
                      const Divider(color: Colors.white24),
                      _buildDetailRow(
                        context: context,
                        icon: Icons.water_drop,
                        label: 'Humidité',
                        value: '${weather.humidity}%',
                        color: Colors.blue,
                      ),
                      const Divider(color: Colors.white24),
                      _buildDetailRow(
                        context: context,
                        icon: Icons.air,
                        label: 'Vitesse du vent',
                        value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                        color: Colors.grey[300]!,
                      ),
                      const Divider(color: Colors.white24),
                      _buildDetailRow(
                        context: context,
                        icon: Icons.location_on,
                        label: 'Coordonnées',
                        value: '${weather.latitude.toStringAsFixed(2)}, ${weather.longitude.toStringAsFixed(2)}',
                        color: Colors.red,
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 200.ms)
                      .slideX(begin: 0.2, end: 0),

                  const SizedBox(height: AppTheme.spacingMedium),

                  // Bouton pour découvrir la ville
                  _buildDiscoverCityButton(context)
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 400.ms)
                      .slideY(begin: 0.2, end: 0),

                  const SizedBox(height: AppTheme.spacingXLarge),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainWeatherCard(BuildContext context) {
    return GlassmorphicCard(
      padding: const EdgeInsets.all(AppTheme.spacingLarge),
      child: Column(
        children: [
          Text(
            weather.cityName,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppTheme.spacingMedium),
          Image.network(
            weather.iconUrl,
            width: 120,
            height: 120,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.wb_sunny,
                size: 120,
                color: Colors.white,
              );
            },
          ),
          const SizedBox(height: AppTheme.spacingMedium),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                weather.temperature.toStringAsFixed(1),
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  '°C',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingSmall),
          Text(
            weather.description.toUpperCase(),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white70,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
    required BuildContext context,
    required String title,
    required List<Widget> children,
  }) {
    return GlassmorphicCard(
      padding: const EdgeInsets.all(AppTheme.spacingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppTheme.spacingMedium),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white70,
              ),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoverCityButton(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.warmGradient,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CityInfoScreen(
                  cityName: weather.cityName,
                  latitude: weather.latitude,
                  longitude: weather.longitude,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(AppTheme.borderRadiusMedium),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppTheme.spacingMedium,
              horizontal: AppTheme.spacingLarge,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_city, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Découvrir ${weather.cityName}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
