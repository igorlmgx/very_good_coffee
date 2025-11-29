import 'package:flutter/material.dart';
import 'package:very_good_coffee/favorite_button/bloc/favorite_button_bloc.dart';
import 'package:very_good_coffee/favorites_gallery/view/favorites_gallery_page.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

class OpenGalleryButton extends StatelessWidget {
  const OpenGalleryButton({
    required this.favoriteButtonBloc,
    super.key,
  });

  final FavoriteButtonBloc favoriteButtonBloc;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () async {
          await Navigator.of(context).push<String?>(
            FavoritesGalleryPage.route(),
          );
          if (!context.mounted) return;

          final imageUrl = favoriteButtonBloc.state.imageUrl;
          favoriteButtonBloc.add(
            FavoriteButtonCheckFavoriteStatus(imageUrl: imageUrl),
          );
        },
        icon: const Icon(Icons.grid_view),
        label: Text(context.l10n.openGalleryButtonLabel),
      ),
    );
  }
}
