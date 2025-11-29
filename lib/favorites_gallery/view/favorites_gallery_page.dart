import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:very_good_coffee/favorites_gallery/bloc/favorites_gallery_bloc.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_empty.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_error.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_grid.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

class FavoritesGalleryPage extends StatelessWidget {
  const FavoritesGalleryPage({super.key});

  static Route<String?> route() {
    return MaterialPageRoute<String?>(
      builder: (_) => const FavoritesGalleryPage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavoritesGalleryBloc(
        localCoffeeImageRepository: context.read<LocalCoffeeImageRepository>(),
      )..add(const FavoritesGalleryRequested()),
      child: const FavoritesGalleryView(),
    );
  }
}

class FavoritesGalleryView extends StatelessWidget {
  const FavoritesGalleryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.favoritesGalleryAppBarTitle),
      ),
      body: BlocBuilder<FavoritesGalleryBloc, FavoritesGalleryState>(
        builder: (context, state) {
          if (state is FavoritesGalleryInitial ||
              state is FavoritesGalleryLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FavoritesGalleryFailure) {
            return GalleryError(
              message: state.errorMessage,
              onTryAgain: () => context
                  .read<FavoritesGalleryBloc>()
                  .add(const FavoritesGalleryRequested()),
            );
          }

          if (state is FavoritesGallerySuccess) {
            if (state.favorites.isEmpty) {
              return const GalleryEmpty();
            }
            
            return GalleryGrid(favorites: state.favorites);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
