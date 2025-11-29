part of 'favorites_gallery_bloc.dart';

abstract class FavoritesGalleryEvent extends Equatable {
  const FavoritesGalleryEvent();

  @override
  List<Object?> get props => [];
}

class FavoritesGalleryRequested extends FavoritesGalleryEvent {
  const FavoritesGalleryRequested();
}

class FavoritesGalleryFavoriteRemoved extends FavoritesGalleryEvent {
  const FavoritesGalleryFavoriteRemoved(this.favorite);

  final FavoriteCoffeeModel favorite;

  @override
  List<Object?> get props => [favorite];
}
