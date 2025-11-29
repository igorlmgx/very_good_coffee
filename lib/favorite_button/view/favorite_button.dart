import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:very_good_coffee/favorite_button/bloc/favorite_button_bloc.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteButtonBloc, FavoriteButtonState>(
      builder: (context, state) {
        final isDisabled =
            state is FavoriteButtonLoading || state is FavoriteButtonBlocked;
        final isFavorite = state is FavoriteButtonSuccess && state.isFavorite;

        final icon = isFavorite ? Icons.favorite : Icons.favorite_border;
        final label = isFavorite
            ? context.l10n.favoriteButtonFavoritedLabel
            : context.l10n.favoriteButtonFavoriteLabel;

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: isDisabled
                ? null
                : () {
                    context.read<FavoriteButtonBloc>().add(
                      const FavoriteButtonToggled(),
                    );
                  },
            icon: Icon(icon),
            label: Text(label),
            style: ElevatedButton.styleFrom(
              backgroundColor: isFavorite
                  ? Theme.of(context).colorScheme.primary
                  : null,
              foregroundColor: isFavorite ? Colors.white : null,
            ),
          ),
        );
      },
    );
  }
}
