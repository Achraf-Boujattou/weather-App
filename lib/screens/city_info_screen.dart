import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/city_info_model.dart';
import '../models/city_image_model.dart';
import '../services/city_info_service.dart';
import '../services/pexels_service.dart';
import '../widgets/city_image_carousel.dart';
import '../widgets/glassmorphic_card.dart';
import '../widgets/loading_indicator.dart';
import '../config/app_theme.dart';

/// Écran d'informations détaillées sur une ville
/// 
/// Affiche description, images, landmarks et informations démographiques
class CityInfoScreen extends StatefulWidget {
  final String cityName;
  final double? latitude;
  final double? longitude;

  const CityInfoScreen({
    super.key,
    required this.cityName,
    this.latitude,
    this.longitude,
  });

  @override
  State<CityInfoScreen> createState() => _CityInfoScreenState();
}

class _CityInfoScreenState extends State<CityInfoScreen> {
  final CityInfoService _cityInfoService = CityInfoService();
  final PexelsService _pexelsService = PexelsService();

  CityInfoModel? _cityInfo;
  List<CityImageModel> _cityImages = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadCityData();
  }

  Future<void> _loadCityData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Charger les informations de la ville avec coordonnées réelles
      final cityInfo = await _cityInfoService.getCityInfo(
        widget.cityName,
        latitude: widget.latitude,
        longitude: widget.longitude,
      );

      // Charger les images en parallèle
      List<CityImageModel> images = [];
      try {
        images = await _pexelsService.searchCityImages(
          widget.cityName,
          perPage: 8,
        );
      } catch (e) {
        // Si erreur Pexels, continuer sans images
        debugPrint('Erreur chargement images: $e');
      }

      setState(() {
        _cityInfo = cityInfo;
        _cityImages = images;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(widget.cityName),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const LoadingIndicator(
        message: 'Chargement des informations...',
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadCityData,
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    if (_cityInfo == null) {
      return const Center(
        child: Text('Aucune information disponible'),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Carrousel d'images
          if (_cityImages.isNotEmpty)
            CityImageCarousel(images: _cityImages, height: 350)
                .animate()
                .fadeIn(duration: 600.ms)
                .slideY(begin: -0.2, end: 0),
          
          if (_cityImages.isEmpty)
            Container(
              height: 250,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_city,
                      size: 80,
                      color: Colors.white.withOpacity(0.8),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.cityName,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: AppTheme.spacingLarge),

          // Informations principales
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Titre et pays
                _buildHeader()
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 600.ms)
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: AppTheme.spacingLarge),

                // Description
                _buildDescriptionCard()
                    .animate()
                    .fadeIn(delay: 300.ms, duration: 600.ms)
                    .slideX(begin: 0.2, end: 0),

                const SizedBox(height: AppTheme.spacingMedium),

                // Informations démographiques
                if (_cityInfo!.population != null)
                  _buildInfoRow(
                    icon: Icons.people,
                    label: 'Population',
                    value: _cityInfo!.formattedPopulation,
                  )
                      .animate()
                      .fadeIn(delay: 400.ms, duration: 600.ms)
                      .slideX(begin: -0.2, end: 0),

                if (_cityInfo!.country.isNotEmpty)
                  _buildInfoRow(
                    icon: Icons.flag,
                    label: 'Pays',
                    value: _cityInfo!.country,
                  )
                      .animate()
                      .fadeIn(delay: 450.ms, duration: 600.ms)
                      .slideX(begin: -0.2, end: 0),

                const SizedBox(height: AppTheme.spacingMedium),

                // Points d'intérêt
                if (_cityInfo!.landmarks.isNotEmpty) ...[
                  Text(
                    'Points d\'intérêt',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 500.ms, duration: 600.ms),
                  const SizedBox(height: AppTheme.spacingMedium),
                  _buildLandmarksList()
                      .animate()
                      .fadeIn(delay: 600.ms, duration: 600.ms)
                      .slideY(begin: 0.1, end: 0),
                ],

                const SizedBox(height: AppTheme.spacingXLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _cityInfo!.name,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        if (_cityInfo!.country.isNotEmpty)
          Text(
            _cityInfo!.country,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.grey[600],
            ),
          ),
      ],
    );
  }

  Widget _buildDescriptionCard() {
    return GlassmorphicCard(
      padding: const EdgeInsets.all(AppTheme.spacingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                'À propos',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingSmall),
          Text(
            _cityInfo!.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.6,
            ),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: AppTheme.spacingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLandmarksList() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _cityInfo!.landmarks.map((landmark) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary.withOpacity(0.1),
                Theme.of(context).colorScheme.secondary.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.place,
                size: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                landmark,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
