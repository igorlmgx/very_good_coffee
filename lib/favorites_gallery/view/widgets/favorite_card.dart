import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:very_good_coffee/favorites_gallery/bloc/favorites_gallery_bloc.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/fullscreen_image_page.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/remove_favorite_button.dart';

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({required this.favorite, super.key});

  final FavoriteCoffeeModel favorite;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        unawaited(
          Navigator.of(context).push(
            FullscreenImagePage.route(favorite.imagePath),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.file(
                File(favorite.imagePath),
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: BlocProvider.value(
                value: context.read<FavoritesGalleryBloc>(),
                child: RemoveFavoriteButton(favorite: favorite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
