import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee/favorites_gallery/bloc/favorites_gallery_bloc.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/remove_favorite_button.dart';

import '../../../helpers/helpers.dart';

class _MockFavoritesGalleryBloc
    extends MockBloc<FavoritesGalleryEvent, FavoritesGalleryState>
    implements FavoritesGalleryBloc {}

class _FakeFavoritesGalleryEvent extends Fake
    implements FavoritesGalleryEvent {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    registerFallbackValue(_FakeFavoritesGalleryEvent());
  });

  group('RemoveFavoriteButton', () {
    late FavoritesGalleryBloc bloc;

    setUp(() {
      bloc = _MockFavoritesGalleryBloc();
      when(() => bloc.state).thenReturn(const FavoritesGalleryInitial());
      whenListen(
        bloc,
        const Stream<FavoritesGalleryState>.empty(),
        initialState: const FavoritesGalleryInitial(),
      );
    });

    testWidgets('dispatches FavoritesGalleryFavoriteRemoved when tapped', (
      tester,
    ) async {
      const favorite = FavoriteCoffeeModel(
        id: 1,
        imagePath: '/tmp/favorite.jpg',
        sourceUrl: 'https://coffee.example/a.jpg',
      );

      await tester.pumpApp(
        BlocProvider.value(
          value: bloc,
          child: const RemoveFavoriteButton(favorite: favorite),
        ),
      );

      await tester.tap(find.byIcon(Icons.delete));

      verify(
        () => bloc.add(const FavoritesGalleryFavoriteRemoved(favorite)),
      ).called(1);
    });
  });
}
