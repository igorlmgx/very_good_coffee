import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';

part 'favorite_button_event.dart';
part 'favorite_button_state.dart';

class FavoriteButtonBloc
    extends Bloc<FavoriteButtonEvent, FavoriteButtonState> {
  FavoriteButtonBloc({
    required LocalCoffeeImageRepository localCoffeeImageRepository,
  }) : _localCoffeeImageRepository = localCoffeeImageRepository,
       super(const FavoriteButtonBlocked(imageUrl: '')) {
    on<FavoriteButtonCheckFavoriteStatus>(_onCheckFavoriteStatus);
    on<FavoriteButtonToggled>(_onToggled);
  }

  final LocalCoffeeImageRepository _localCoffeeImageRepository;

  Future<void> _onCheckFavoriteStatus(
    FavoriteButtonCheckFavoriteStatus event,
    Emitter<FavoriteButtonState> emit,
  ) async {
    final imageUrl = event.imageUrl;
    if (imageUrl.isEmpty) {
      emit(const FavoriteButtonBlocked(imageUrl: ''));
      return;
    }

    emit(FavoriteButtonLoading(imageUrl: imageUrl));

    try {
      final favorite = await _localCoffeeImageRepository
          .findFavoriteBySourceUrl(imageUrl);
      emit(
        FavoriteButtonSuccess(
          imageUrl: imageUrl,
          favorite: favorite,
        ),
      );
    } on Object catch (_) {
      emit(FavoriteButtonFailure(imageUrl: imageUrl));
    }
  }

  Future<void> _onToggled(
    FavoriteButtonToggled event,
    Emitter<FavoriteButtonState> emit,
  ) async {
    final currentState = state;
    final imageUrl = currentState.imageUrl;
    if (currentState is! FavoriteButtonSuccess) {
      return;
    }

    final wasFavorite = currentState.isFavorite;

    emit(FavoriteButtonLoading(imageUrl: imageUrl));

    try {
      if (wasFavorite) {
        final favorite = currentState.favorite;
        if (favorite == null) {
          emit(FavoriteButtonFailure(imageUrl: imageUrl));
          return;
        }
        await _localCoffeeImageRepository.deleteFavorite(favorite);
        emit(
          FavoriteButtonSuccess(
            imageUrl: imageUrl,
          ),
        );
      } else {
        final savedFavorite = await _localCoffeeImageRepository.saveFavorite(
          imageUrl,
        );
        emit(
          FavoriteButtonSuccess(
            imageUrl: imageUrl,
            favorite: savedFavorite,
          ),
        );
      }
    } on Object catch (_) {
      emit(FavoriteButtonFailure(imageUrl: imageUrl));
    }
  }
}
