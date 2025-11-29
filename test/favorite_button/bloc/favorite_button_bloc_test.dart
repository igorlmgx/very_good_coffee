import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee/favorite_button/bloc/favorite_button_bloc.dart';

class _MockLocalCoffeeImageRepository extends Mock
    implements LocalCoffeeImageRepository {}

void main() {
  group('FavoriteButtonBloc', () {
    late LocalCoffeeImageRepository repository;
    const imageUrl = 'https://example.com/coffee.jpg';
    const favorite = FavoriteCoffeeModel(
      id: 1,
      imagePath: '/tmp/coffee.jpg',
      sourceUrl: imageUrl,
    );

    setUp(() {
      repository = _MockLocalCoffeeImageRepository();
    });

    blocTest<FavoriteButtonBloc, FavoriteButtonState>(
      'initial state is FavoriteButtonBlocked',
      build: () => FavoriteButtonBloc(
        localCoffeeImageRepository: repository,
      ),
      verify: (bloc) => expect(
        bloc.state,
        const FavoriteButtonBlocked(imageUrl: ''),
      ),
    );

    blocTest<FavoriteButtonBloc, FavoriteButtonState>(
      'emits FavoriteButtonLoading and FavoriteButtonSuccess '
      'when checking favorite status',
      build: () => FavoriteButtonBloc(
        localCoffeeImageRepository: repository,
      ),
      setUp: () {
        when(
          () => repository.findFavoriteBySourceUrl(imageUrl),
        ).thenAnswer((_) async => favorite);
      },
      act: (bloc) => bloc.add(
        const FavoriteButtonCheckFavoriteStatus(imageUrl: imageUrl),
      ),
      expect: () => [
        const FavoriteButtonLoading(imageUrl: imageUrl),
        const FavoriteButtonSuccess(
          imageUrl: imageUrl,
          favorite: favorite,
        ),
      ],
    );

    blocTest<FavoriteButtonBloc, FavoriteButtonState>(
      'emits FavoriteButtonLoading and FavoriteButtonSuccess '
      'when toggling favorite status',
      build: () => FavoriteButtonBloc(
        localCoffeeImageRepository: repository,
      ),
      seed: () => const FavoriteButtonSuccess(
        imageUrl: imageUrl,
      ),
      setUp: () {
        when(
          () => repository.saveFavorite(imageUrl),
        ).thenAnswer((_) async => favorite);
      },
      act: (bloc) => bloc.add(const FavoriteButtonToggled()),
      expect: () => [
        const FavoriteButtonLoading(imageUrl: imageUrl),
        const FavoriteButtonSuccess(
          imageUrl: imageUrl,
          favorite: favorite,
        ),
      ],
      verify: (_) {
        verify(() => repository.saveFavorite(imageUrl)).called(1);
      },
    );

    blocTest<FavoriteButtonBloc, FavoriteButtonState>(
      'emits FavoriteButtonLoading and FavoriteButtonSuccess '
      'when deleting favorite',
      build: () => FavoriteButtonBloc(
        localCoffeeImageRepository: repository,
      ),
      seed: () => const FavoriteButtonSuccess(
        imageUrl: imageUrl,
        favorite: favorite,
      ),
      setUp: () {
        when(
          () => repository.deleteFavorite(favorite),
        ).thenAnswer((_) async {});
      },
      act: (bloc) => bloc.add(const FavoriteButtonToggled()),
      expect: () => [
        const FavoriteButtonLoading(imageUrl: imageUrl),
        const FavoriteButtonSuccess(
          imageUrl: imageUrl,
        ),
      ],
      verify: (_) {
        verify(() => repository.deleteFavorite(favorite)).called(1);
      },
    );

    blocTest<FavoriteButtonBloc, FavoriteButtonState>(
      'emits FavoriteButtonLoading and FavoriteButtonFailure '
      'when repository throws while saving',
      build: () => FavoriteButtonBloc(
        localCoffeeImageRepository: repository,
      ),
      seed: () => const FavoriteButtonSuccess(
        imageUrl: imageUrl,
      ),
      setUp: () {
        when(
          () => repository.saveFavorite(imageUrl),
        ).thenThrow(FavoriteSaveFailure('error'));
      },
      act: (bloc) => bloc.add(const FavoriteButtonToggled()),
      expect: () => [
        const FavoriteButtonLoading(imageUrl: imageUrl),
        const FavoriteButtonFailure(imageUrl: imageUrl),
      ],
    );
  });
}
