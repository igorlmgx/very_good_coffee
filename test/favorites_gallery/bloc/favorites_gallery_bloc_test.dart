import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee/favorites_gallery/bloc/favorites_gallery_bloc.dart';

class _MockLocalCoffeeImageRepository extends Mock
    implements LocalCoffeeImageRepository {}

void main() {
  group('FavoritesGalleryBloc', () {
    late LocalCoffeeImageRepository repository;
    const favorite = FavoriteCoffeeModel(
      id: 1,
      imagePath: '/tmp/a.jpg',
      sourceUrl: 'https://coffee.example/a.jpg',
    );

    setUp(() {
      repository = _MockLocalCoffeeImageRepository();
    });

    test('initial state is FavoritesGalleryInitial', () {
      final bloc = FavoritesGalleryBloc(
        localCoffeeImageRepository: repository,
      );

      expect(bloc.state, equals(const FavoritesGalleryInitial()));
    });

    blocTest<FavoritesGalleryBloc, FavoritesGalleryState>(
      'emits loading then success when favorites load succeeds',
      build: () => FavoritesGalleryBloc(
        localCoffeeImageRepository: repository,
      ),
      setUp: () {
        when(
          () => repository.fetchFavorites(),
        ).thenAnswer((_) async => [favorite]);
      },
      act: (bloc) => bloc.add(const FavoritesGalleryRequested()),
      expect: () => [
        const FavoritesGalleryLoading(),
        const FavoritesGallerySuccess(favorites: [favorite]),
      ],
      verify: (_) {
        verify(() => repository.fetchFavorites()).called(1);
      },
    );

    blocTest<FavoritesGalleryBloc, FavoritesGalleryState>(
      'emits failure when loading favorites throws',
      build: () => FavoritesGalleryBloc(
        localCoffeeImageRepository: repository,
      ),
      setUp: () {
        when(
          () => repository.fetchFavorites(),
        ).thenThrow(Exception('db down'));
      },
      act: (bloc) => bloc.add(const FavoritesGalleryRequested()),
      expect: () => [
        const FavoritesGalleryLoading(),
        const FavoritesGalleryFailure(
          errorMessage: 'Exception: db down',
        ),
      ],
    );

    blocTest<FavoritesGalleryBloc, FavoritesGalleryState>(
      'emits success with updated favorites after removing one',
      build: () => FavoritesGalleryBloc(
        localCoffeeImageRepository: repository,
      ),
      seed: () => const FavoritesGallerySuccess(favorites: [favorite]),
      setUp: () {
        when(() => repository.deleteFavorite(favorite)).thenAnswer(
          (_) async {},
        );
        when(
          () => repository.fetchFavorites(),
        ).thenAnswer((_) async => const []);
      },
      act: (bloc) => bloc.add(const FavoritesGalleryFavoriteRemoved(favorite)),
      expect: () => [
        const FavoritesGallerySuccess(favorites: []),
      ],
      verify: (_) {
        verify(() => repository.deleteFavorite(favorite)).called(1);
        verify(() => repository.fetchFavorites()).called(1);
      },
    );

    blocTest<FavoritesGalleryBloc, FavoritesGalleryState>(
      'emits failure when deleting a favorite throws',
      build: () => FavoritesGalleryBloc(
        localCoffeeImageRepository: repository,
      ),
      seed: () => const FavoritesGallerySuccess(favorites: [favorite]),
      setUp: () {
        when(() => repository.deleteFavorite(favorite)).thenThrow(
          FavoriteDeleteFailure('permission denied'),
        );
      },
      act: (bloc) => bloc.add(const FavoritesGalleryFavoriteRemoved(favorite)),
      expect: () => [
        const FavoritesGalleryFailure(
          favorites: [favorite],
          errorMessage: 'FavoriteDeleteFailure: permission denied',
        ),
      ],
    );
  });
}

