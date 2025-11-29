import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';
import 'package:very_good_coffee/favorite_button/bloc/favorite_button_bloc.dart';
import 'package:very_good_coffee/favorite_button/view/favorite_button.dart';
import 'package:very_good_coffee/favorites_gallery/view/favorites_gallery_page.dart';
import 'package:very_good_coffee/l10n/l10n.dart';
import 'package:very_good_coffee/random_coffee_image/bloc/random_coffee_image_bloc.dart';
import 'package:very_good_coffee/random_coffee_image/view/widgets/network_coffee_image.dart';
import 'package:very_good_coffee/random_coffee_image/view/widgets/open_gallery_button.dart';
import 'package:very_good_coffee/random_coffee_image/view/widgets/refresh_coffee_image_button.dart';

class RandomCoffeeImagePage extends StatelessWidget {
  const RandomCoffeeImagePage({super.key});

  static const double _imageHeight = 280;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.randomCoffeeImageAppBarTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.photo_library_outlined),
            tooltip: context.l10n.randomCoffeeImageFavoritesGalleryTooltip,
            onPressed: () => Navigator.of(context).push(
              FavoritesGalleryPage.route(),
            ),
          ),
        ],
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<RandomCoffeeImageBloc>(
            create: (context) => RandomCoffeeImageBloc(
              remoteCoffeeImageRepository: context
                  .read<RemoteCoffeeImageRepository>(),
            )..add(const NewCoffeeImageRequested()),
          ),
          BlocProvider<FavoriteButtonBloc>(
            create: (context) => FavoriteButtonBloc(
              localCoffeeImageRepository: context
                  .read<LocalCoffeeImageRepository>(),
            ),
          ),
        ],
        child: Builder(
          builder: (context) {
            final favoriteButtonBloc = context.read<FavoriteButtonBloc>();
            final randomCoffeeImageBloc = context.read<RandomCoffeeImageBloc>();

            return BlocListener<RandomCoffeeImageBloc, RandomCoffeeImageState>(
              listener: (context, state) {
                if (state is RandomCoffeeImageSuccess) {
                  final imageUrl = state.coffeeImageUrl;

                  favoriteButtonBloc.add(
                    FavoriteButtonCheckFavoriteStatus(imageUrl: imageUrl),
                  );
                }

                if (state is RandomCoffeeImageFailure) {
                  favoriteButtonBloc.add(const FavoriteButtonBlock());
                }
              },
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: _imageHeight,
                        width: double.infinity,
                        child: NetworkCoffeeImage(
                          onImageReady: (url) => favoriteButtonBloc.add(
                            FavoriteButtonCheckFavoriteStatus(imageUrl: url),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      RefreshCoffeeImageButton(
                        onPressed: () => randomCoffeeImageBloc.add(
                          const NewCoffeeImageRequested(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const FavoriteButton(),
                      const SizedBox(height: 12),
                      OpenGalleryButton(
                        favoriteButtonBloc: favoriteButtonBloc,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
