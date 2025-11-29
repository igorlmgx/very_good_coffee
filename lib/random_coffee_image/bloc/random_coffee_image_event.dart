part of 'random_coffee_image_bloc.dart';

abstract class RandomCoffeeImageEvent extends Equatable {
  const RandomCoffeeImageEvent();

  @override
  List<Object> get props => [];
}

class NewCoffeeImageRequested extends RandomCoffeeImageEvent {
  const NewCoffeeImageRequested();

  @override
  List<Object> get props => [];
}
