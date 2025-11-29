import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:very_good_coffee/favorites_gallery/bloc/favorites_gallery_bloc.dart';

class RemoveFavoriteButton extends StatelessWidget {
  const RemoveFavoriteButton({required this.favorite, super.key});

  final FavoriteCoffeeModel favorite;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black45,
      shape: const CircleBorder(),
      child: IconButton(
        icon: const Icon(Icons.delete, color: Colors.white),
        onPressed: () {
          context.read<FavoritesGalleryBloc>().add(
            FavoritesGalleryFavoriteRemoved(favorite),
          );
        },
      ),
    );
  }
}
