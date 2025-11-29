import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee/favorite_button/bloc/favorite_button_bloc.dart';
import 'package:very_good_coffee/favorites_gallery/view/favorites_gallery_page.dart';
import 'package:very_good_coffee/l10n/l10n.dart';
import 'package:very_good_coffee/random_coffee_image/view/widgets/open_gallery_button.dart';

class _MockFavoriteButtonBloc
    extends MockBloc<FavoriteButtonEvent, FavoriteButtonState>
    implements FavoriteButtonBloc {}

class _FakeFavoriteButtonEvent extends Fake implements FavoriteButtonEvent {}

class _MockLocalCoffeeImageRepository extends Mock
    implements LocalCoffeeImageRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    registerFallbackValue(_FakeFavoriteButtonEvent());
  });

  group('OpenGalleryButton', () {
    late FavoriteButtonBloc favoriteButtonBloc;
    late LocalCoffeeImageRepository repository;
    const imageUrl = 'https://coffee.example/current';

    setUp(() {
      favoriteButtonBloc = _MockFavoriteButtonBloc();
      repository = _MockLocalCoffeeImageRepository();

      when(() => favoriteButtonBloc.state).thenReturn(
        const FavoriteButtonSuccess(imageUrl: imageUrl),
      );
      when(() => repository.fetchFavorites()).thenAnswer((_) async => []);

      whenListen(
        favoriteButtonBloc,
        const Stream<FavoriteButtonState>.empty(),
        initialState:
            const FavoriteButtonSuccess(imageUrl: imageUrl),
      );
    });

    tearDown(() async {
      await favoriteButtonBloc.close();
    });

    testWidgets('opens gallery and re-checks favorite status on return',
        (tester) async {
      await tester.pumpWidget(
        RepositoryProvider<LocalCoffeeImageRepository>.value(
          value: repository,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: OpenGalleryButton(
                favoriteButtonBloc: favoriteButtonBloc,
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(OpenGalleryButton));
      await tester.pumpAndSettle();

      expect(find.byType(FavoritesGalleryPage), findsOneWidget);

      Navigator.of(
        tester.element(find.byType(FavoritesGalleryPage)),
      ).pop();

      await tester.pumpAndSettle();

      verify(
        () => favoriteButtonBloc.add(
          const FavoriteButtonCheckFavoriteStatus(
            imageUrl: imageUrl,
          ),
        ),
      ).called(1);
    });
  });
}
