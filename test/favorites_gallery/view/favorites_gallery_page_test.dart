import 'dart:io';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee/favorites_gallery/bloc/favorites_gallery_bloc.dart';
import 'package:very_good_coffee/favorites_gallery/view/favorites_gallery_page.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/favorite_card.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_empty.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_error.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_grid.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

import '../../helpers/helpers.dart';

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

  group('FavoritesGalleryView', () {
    late FavoritesGalleryBloc bloc;
    late Directory tempDir;
    late FavoriteCoffeeModel favorite;

    Future<void> pumpView(WidgetTester tester) {
      return tester.pumpApp(
        BlocProvider.value(
          value: bloc,
          child: const FavoritesGalleryView(),
        ),
      );
    }

    void setBlocState(FavoritesGalleryState state) {
      when(() => bloc.state).thenReturn(state);
      whenListen<FavoritesGalleryState>(
        bloc,
        const Stream<FavoritesGalleryState>.empty(),
        initialState: state,
      );
    }

    setUp(() async {
      bloc = _MockFavoritesGalleryBloc();
      tempDir = await Directory.systemTemp.createTemp('gallery_view_test');
      final file = File('${tempDir.path}/coffee.jpg');
      await file.writeAsBytes(List.generate(10, (index) => index));

      favorite = FavoriteCoffeeModel(
        id: 1,
        imagePath: file.path,
        sourceUrl: 'https://coffee.example/a.jpg',
      );
    });

    tearDown(() async {
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    testWidgets('shows a progress indicator while loading', (tester) async {
      setBlocState(const FavoritesGalleryLoading());

      await pumpView(tester);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows GalleryError when failure occurs', (tester) async {
      setBlocState(
        const FavoritesGalleryFailure(errorMessage: 'Something went wrong'),
      );

      await pumpView(tester);

      final context = tester.element(find.byType(FavoritesGalleryView));

      expect(find.byType(GalleryError), findsOneWidget);
      await tester.tap(
        find.text(context.l10n.favoritesGalleryErrorTryAgainLabel),
      );
      await tester.pump();

      verify(
        () => bloc.add(const FavoritesGalleryRequested()),
      ).called(1);
    });

    testWidgets('shows GalleryEmpty when there are no favorites', (
      tester,
    ) async {
      setBlocState(const FavoritesGallerySuccess(favorites: []));

      await pumpView(tester);

      expect(find.byType(GalleryEmpty), findsOneWidget);
    });

    testWidgets('shows GalleryGrid when favorites exist', (tester) async {
      setBlocState(
        FavoritesGallerySuccess(favorites: [favorite]),
      );

      await pumpView(tester);

      expect(find.byType(GalleryGrid), findsOneWidget);
      expect(find.byType(FavoriteCard), findsOneWidget);
    });
  });
}
