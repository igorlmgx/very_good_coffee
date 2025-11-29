import 'package:flutter/material.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

class GalleryEmpty extends StatelessWidget {
  const GalleryEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        context.l10n.favoritesGalleryEmptyMessage,
        textAlign: TextAlign.center,
      ),
    );
  }
}
