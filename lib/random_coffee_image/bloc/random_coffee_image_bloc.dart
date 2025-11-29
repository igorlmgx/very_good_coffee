import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';

part 'random_coffee_image_event.dart';

part 'random_coffee_image_state.dart';

class RandomCoffeeImageBloc
    extends Bloc<RandomCoffeeImageEvent, RandomCoffeeImageState> {
  RandomCoffeeImageBloc({
    required RemoteCoffeeImageRepository remoteCoffeeImageRepository,
  })  : _remoteCoffeeImageRepository = remoteCoffeeImageRepository,
        super(const RandomCoffeeImageInitial()) {
    on<NewCoffeeImageRequested>(_onCoffeeImageFetched);
  }

  final RemoteCoffeeImageRepository _remoteCoffeeImageRepository;

  Future<void> _onCoffeeImageFetched(
    NewCoffeeImageRequested event,
    Emitter<RandomCoffeeImageState> emit,
  ) async {
    emit(const RandomCoffeeImageLoading());
    try {
      final coffeeImageUrl =
          await _remoteCoffeeImageRepository.fetchRandomCoffeeImageUrl();
      emit(RandomCoffeeImageSuccess(coffeeImageUrl: coffeeImageUrl));
    } on Object catch (error) {
      emit(RandomCoffeeImageFailure(errorMessage: error.toString()));
    }
  }
}
