import 'package:flutter/material.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

class GalleryError extends StatelessWidget {
  const GalleryError({
    required this.onTryAgain,
    this.message,
    super.key,
  });

  final String? message;
  final VoidCallback onTryAgain;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48),
          const SizedBox(height: 8),
          Text(
            message ?? context.l10n.favoritesGalleryErrorGenericMessage,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onTryAgain,
            child: Text(context.l10n.favoritesGalleryErrorTryAgainLabel),
          ),
        ],
      ),
    );
  }
}
