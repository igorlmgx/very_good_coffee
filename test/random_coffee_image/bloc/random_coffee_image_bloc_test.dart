import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';
import 'package:very_good_coffee/random_coffee_image/bloc/random_coffee_image_bloc.dart';

class _MockRemoteCoffeeImageRepository extends Mock
    implements RemoteCoffeeImageRepository {}

void main() {
  group('RandomCoffeeImageBloc', () {
    late RemoteCoffeeImageRepository repository;
    const imageUrl = 'https://coffee.example/random.jpg';

    setUp(() {
      repository = _MockRemoteCoffeeImageRepository();
    });

    test('initial state is RandomCoffeeImageInitial', () {
      final bloc = RandomCoffeeImageBloc(
        remoteCoffeeImageRepository: repository,
      );

      expect(bloc.state, equals(const RandomCoffeeImageInitial()));
    });

    blocTest<RandomCoffeeImageBloc, RandomCoffeeImageState>(
      'emits loading then success when repository returns a URL',
      build: () => RandomCoffeeImageBloc(
        remoteCoffeeImageRepository: repository,
      ),
      setUp: () {
        when(
          () => repository.fetchRandomCoffeeImageUrl(),
        ).thenAnswer((_) async => imageUrl);
      },
      act: (bloc) => bloc.add(const NewCoffeeImageRequested()),
      expect: () => [
        const RandomCoffeeImageLoading(),
        const RandomCoffeeImageSuccess(coffeeImageUrl: imageUrl),
      ],
      verify: (_) {
        verify(() => repository.fetchRandomCoffeeImageUrl()).called(1);
      },
    );

    blocTest<RandomCoffeeImageBloc, RandomCoffeeImageState>(
      'emits failure when repository throws',
      build: () => RandomCoffeeImageBloc(
        remoteCoffeeImageRepository: repository,
      ),
      setUp: () {
        when(
          () => repository.fetchRandomCoffeeImageUrl(),
        ).thenThrow(Exception('error'));
      },
      act: (bloc) => bloc.add(const NewCoffeeImageRequested()),
      expect: () => [
        const RandomCoffeeImageLoading(),
        const RandomCoffeeImageFailure(errorMessage: 'Exception: error'),
      ],
    );
  });
}

