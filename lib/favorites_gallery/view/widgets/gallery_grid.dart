import 'package:flutter/material.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/favorite_card.dart';

class GalleryGrid extends StatelessWidget {
  const GalleryGrid({
    required this.favorites,
    super.key,
  });

  final List<FavoriteCoffeeModel> favorites;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final favorite = favorites[index];
        return FavoriteCard(favorite: favorite);
      },
    );
  }
}
