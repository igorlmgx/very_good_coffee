part of 'favorite_button_bloc.dart';

sealed class FavoriteButtonState extends Equatable {
  const FavoriteButtonState({required this.imageUrl});

  final String imageUrl;
}

class FavoriteButtonBlocked extends FavoriteButtonState {
  const FavoriteButtonBlocked({required super.imageUrl});

  @override
  List<Object?> get props => [imageUrl];
}

class FavoriteButtonLoading extends FavoriteButtonState {
  const FavoriteButtonLoading({required super.imageUrl});

  @override
  List<Object?> get props => [imageUrl];
}

class FavoriteButtonFailure extends FavoriteButtonState {
  const FavoriteButtonFailure({required super.imageUrl});

  @override
  List<Object?> get props => [imageUrl];
}

class FavoriteButtonSuccess extends FavoriteButtonState {
  const FavoriteButtonSuccess({
    required super.imageUrl,
    this.favorite,
  });

  bool get isFavorite => favorite != null;
  final FavoriteCoffeeModel? favorite;

  @override
  List<Object?> get props => [imageUrl, favorite];
}
