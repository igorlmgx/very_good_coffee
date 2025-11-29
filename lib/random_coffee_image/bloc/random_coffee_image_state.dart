part of 'random_coffee_image_bloc.dart';

abstract class RandomCoffeeImageState extends Equatable {
  const RandomCoffeeImageState();
}

class RandomCoffeeImageInitial extends RandomCoffeeImageState {
  const RandomCoffeeImageInitial();

  @override
  List<Object> get props => [];
}

class RandomCoffeeImageLoading extends RandomCoffeeImageState {
  const RandomCoffeeImageLoading();

  @override
  List<Object> get props => [];
}

class RandomCoffeeImageSuccess extends RandomCoffeeImageState {
  const RandomCoffeeImageSuccess({required this.coffeeImageUrl});

  final String coffeeImageUrl;

  @override
  List<Object> get props => [coffeeImageUrl];
}

class RandomCoffeeImageFailure extends RandomCoffeeImageState {
  const RandomCoffeeImageFailure({required this.errorMessage});

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}
