import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../models/city_image_model.dart';

/// Carrousel d'images de ville avec PageView
/// 
/// Affiche plusieurs images en défilement avec indicateurs
class CityImageCarousel extends StatefulWidget {
  final List<CityImageModel> images;
  final double height;

  const CityImageCarousel({
    super.key,
    required this.images,
    this.height = 300,
  });

  @override
  State<CityImageCarousel> createState() => _CityImageCarouselState();
}

class _CityImageCarouselState extends State<CityImageCarousel> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Auto-play
    if (widget.images.isNotEmpty) {
      Future.delayed(const Duration(seconds: 5), _autoPlay);
    }
  }

  void _autoPlay() {
    if (!mounted || widget.images.isEmpty) return;
    
    final nextPage = (_currentIndex + 1) % widget.images.length;
    _pageController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 800),
      curve: Curves.fastOutSlowIn,
    );
    
    Future.delayed(const Duration(seconds: 5), _autoPlay);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return _buildPlaceholder();
    }

    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: widget.images.length,
            itemBuilder: (context, index) {
              return _buildImageItem(widget.images[index]);
            },
          ),
        ),
        const SizedBox(height: 12),
        SmoothPageIndicator(
          controller: _pageController,
          count: widget.images.length,
          effect: ExpandingDotsEffect(
            activeDotColor: Theme.of(context).colorScheme.primary,
            dotColor: Colors.grey.withOpacity(0.4),
            dotHeight: 8,
            dotWidth: 8,
            expansionFactor: 3,
          ),
        ),
        if (widget.images[_currentIndex].photographer.isNotEmpty)
          _buildPhotographerCredit(),
      ],
    );
  }

  Widget _buildImageItem(CityImageModel image) {
    return CachedNetworkImage(
      imageUrl: image.imageUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: Colors.grey[300],
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        color: Colors.grey[300],
        child: const Icon(
          Icons.image_not_supported,
          size: 64,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildPhotographerCredit() {
    final image = widget.images[_currentIndex];
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        'Photo par ${image.photographer}',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Colors.grey[600],
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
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
              'Aucune image disponible',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Images disponibles uniquement pour les grandes métropoles',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
