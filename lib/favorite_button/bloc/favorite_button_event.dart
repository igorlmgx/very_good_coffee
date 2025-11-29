part of 'favorite_button_bloc.dart';

abstract class FavoriteButtonEvent extends Equatable {
  const FavoriteButtonEvent();

  @override
  List<Object?> get props => [];
}

class FavoriteButtonCheckFavoriteStatus extends FavoriteButtonEvent {
  const FavoriteButtonCheckFavoriteStatus({required this.imageUrl});

  final String imageUrl;

  @override
  List<Object?> get props => [imageUrl];
}

class FavoriteButtonToggled extends FavoriteButtonEvent {
  const FavoriteButtonToggled();
}

class FavoriteButtonBlock extends FavoriteButtonEvent {
  const FavoriteButtonBlock();
}
