import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:very_good_coffee/l10n/l10n.dart';
import 'package:very_good_coffee/random_coffee_image/bloc/random_coffee_image_bloc.dart';

class NetworkCoffeeImage extends StatelessWidget {
  const NetworkCoffeeImage({
    super.key,
    this.onImageReady,
  });

  final void Function(String imageUrl)? onImageReady;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RandomCoffeeImageBloc, RandomCoffeeImageState>(
      builder: (context, state) {
        if (state is RandomCoffeeImageLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RandomCoffeeImageSuccess) {
          onImageReady?.call(state.coffeeImageUrl);
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox.expand(
              child: Image.network(
                state.coffeeImageUrl,
                fit: BoxFit.cover,
              ),
            ),
          );
        }
        if (state is RandomCoffeeImageFailure) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
              ),
              const SizedBox(height: 8),
              Text(
                context.l10n.randomCoffeeImageErrorMessage,
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
