import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Widget d'indicateur de chargement moderne
/// 
/// Affiche un shimmer élégant pendant les chargements
class LoadingIndicator extends StatelessWidget {
  final String? message;

  const LoadingIndicator({
    super.key,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animation shimmer
          Shimmer.fromColors(
            baseColor: Theme.of(context).colorScheme.primary,
            highlightColor: Theme.of(context).colorScheme.primaryContainer,
            child: const Icon(
              Icons.cloud,
              size: 80,
            ),
          ),
          const SizedBox(height: 24),
          if (message != null)
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}


