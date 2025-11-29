part of 'favorites_gallery_bloc.dart';

sealed class FavoritesGalleryState extends Equatable {
  const FavoritesGalleryState({
    this.favorites = const []
  });

  final List<FavoriteCoffeeModel> favorites;

  @override
  List<Object?> get props => [favorites];
}

class FavoritesGalleryInitial extends FavoritesGalleryState {
  const FavoritesGalleryInitial();
}

class FavoritesGalleryLoading extends FavoritesGalleryState {
  const FavoritesGalleryLoading({super.favorites});
}

class FavoritesGallerySuccess extends FavoritesGalleryState {
  const FavoritesGallerySuccess({required super.favorites});
}

class FavoritesGalleryFailure extends FavoritesGalleryState {
  const FavoritesGalleryFailure({
    required this.errorMessage,
    super.favorites,
  });

  final String errorMessage;

  @override
  List<Object?> get props => [favorites, errorMessage];
}
