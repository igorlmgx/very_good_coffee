import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';

part 'favorites_gallery_event.dart';
part 'favorites_gallery_state.dart';

class FavoritesGalleryBloc
    extends Bloc<FavoritesGalleryEvent, FavoritesGalleryState> {
  FavoritesGalleryBloc({
    required LocalCoffeeImageRepository localCoffeeImageRepository,
  }) : _localCoffeeImageRepository = localCoffeeImageRepository,
       super(const FavoritesGalleryInitial()) {
    on<FavoritesGalleryRequested>(_onRequested);
    on<FavoritesGalleryFavoriteRemoved>(_onFavoriteRemoved);
  }

  final LocalCoffeeImageRepository _localCoffeeImageRepository;

  Future<void> _onRequested(
    FavoritesGalleryRequested event,
    Emitter<FavoritesGalleryState> emit,
  ) async {
    final currentFavorites = state.favorites;
    emit(FavoritesGalleryLoading(favorites: currentFavorites));
    try {
      final favorites = await _localCoffeeImageRepository.fetchFavorites();
      emit(
        FavoritesGallerySuccess(
          favorites: favorites,
        ),
      );
    } on Object catch (error) {
      emit(
        FavoritesGalleryFailure(
          favorites: currentFavorites,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onFavoriteRemoved(
    FavoritesGalleryFavoriteRemoved event,
    Emitter<FavoritesGalleryState> emit,
  ) async {
    final currentFavorites = state.favorites;
    try {
      await _localCoffeeImageRepository.deleteFavorite(event.favorite);
      final favorites = await _localCoffeeImageRepository.fetchFavorites();
      emit(
        FavoritesGallerySuccess(
          favorites: favorites,
        ),
      );
    } on Object catch (error) {
      emit(
        FavoritesGalleryFailure(
          favorites: currentFavorites,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
