import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sqflite_database/sqflite_database.dart';

class _MockSqfliteDatabase extends Mock implements SqfliteDatabase {}

class _MockHttpClient extends Mock implements http.Client {}

class _FakePathProviderPlatform extends PathProviderPlatform {
  _FakePathProviderPlatform(this.directory);

  final Directory directory;

  @override
  Future<String?> getApplicationDocumentsPath() async => directory.path;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    registerFallbackValue(Uri.parse('https://coffee.example/fallback.jpg'));
  });

  group('LocalCoffeeImageRepository', () {
    late SqfliteDatabase database;
    late http.Client httpClient;
    late LocalCoffeeImageRepository repository;
    late Directory documentsDirectory;

    setUp(() async {
      database = _MockSqfliteDatabase();
      httpClient = _MockHttpClient();

      documentsDirectory = await Directory.systemTemp.createTemp(
        'local_repo_test',
      );

      PathProviderPlatform.instance = _FakePathProviderPlatform(
        documentsDirectory,
      );

      repository = LocalCoffeeImageRepository(
        database: database,
        httpClient: httpClient,
      );
    });

    tearDown(() async {
      if (documentsDirectory.existsSync()) {
        await documentsDirectory.delete(recursive: true);
      }
    });

    test('fetchFavorites returns mapped models', () async {
      final rows = [
        {
          'id': 1,
          'image_path': '/tmp/coffee.jpg',
          'source_url': 'https://coffee.example/a.jpg',
        },
      ];
      when(
        () => database.query(
          any(),
          orderBy: any(named: 'orderBy'),
        ),
      ).thenAnswer((_) async => rows);

      final favorites = await repository.fetchFavorites();

      expect(favorites, equals([FavoriteCoffeeModel.fromMap(rows.first)]));
    });

    test('saveFavorite downloads, persists and stores new favorite', () async {
      const imageUrl = 'https://coffee.example/new.jpg';
      when(
        () => database.query(
          any(),
          where: any(named: 'where'),
          whereArgs: any(named: 'whereArgs'),
        ),
      ).thenAnswer((_) async => []);
      when(
        () => database.insert(
          any(),
          any(),
        ),
      ).thenAnswer((_) async => 7);
      when(
        () => httpClient.get(Uri.parse(imageUrl)),
      ).thenAnswer(
        (_) async => http.Response('binary', 200),
      );

      final favorite = await repository.saveFavorite(imageUrl);

      final expectedPath = p.join(
        documentsDirectory.path,
        'favorite_coffees',
        'new.jpg',
      );

      expect(favorite.id, equals(7));
      expect(favorite.sourceUrl, equals(imageUrl));
      expect(favorite.imagePath, equals(expectedPath));
      expect(File(expectedPath).existsSync(), isTrue);
    });

    test('saveFavorite throws FavoriteSaveFailure '
        'on download failure', () async {
      const imageUrl = 'https://coffee.example/error.jpg';
      when(
        () => database.query(
          any(),
          where: any(named: 'where'),
          whereArgs: any(named: 'whereArgs'),
        ),
      ).thenAnswer((_) async => []);
      when(
        () => httpClient.get(Uri.parse(imageUrl)),
      ).thenAnswer(
        (_) async => http.Response('not ok', 500),
      );

      expect(
        () => repository.saveFavorite(imageUrl),
        throwsA(
          isA<FavoriteSaveFailure>().having(
            (failure) => failure.message,
            'message',
            contains('status 500'),
          ),
        ),
      );
    });

    test('deleteFavorite removes record and local file', () async {
      final favoritesDir = Directory(
        p.join(documentsDirectory.path, 'favorite_coffees'),
      )..createSync(recursive: true);
      final file = File(p.join(favoritesDir.path, 'a.jpg'))
        ..writeAsStringSync('image');
      final favorite = FavoriteCoffeeModel(
        id: 1,
        imagePath: file.path,
        sourceUrl: 'https://coffee.example/a.jpg',
      );

      when(
        () => database.delete(
          any(),
          where: any(named: 'where'),
          whereArgs: any(named: 'whereArgs'),
        ),
      ).thenAnswer((_) async => 1);

      await repository.deleteFavorite(favorite);

      expect(file.existsSync(), isFalse);
      verify(
        () => database.delete(
          any(),
          where: 'id = ?',
          whereArgs: [1],
        ),
      ).called(1);
    });

    test('deleteFavorite throws FavoriteDeleteFailure '
        'when database fails', () async {
      const favorite = FavoriteCoffeeModel(
        id: 1,
        imagePath: '/tmp/missing.jpg',
        sourceUrl: 'https://coffee.example/a.jpg',
      );

      when(
        () => database.delete(
          any(),
          where: any(named: 'where'),
          whereArgs: any(named: 'whereArgs'),
        ),
      ).thenThrow(Exception('locked'));

      expect(
        () => repository.deleteFavorite(favorite),
        throwsA(
          isA<FavoriteDeleteFailure>().having(
            (failure) => failure.message,
            'message',
            contains('locked'),
          ),
        ),
      );
    });
  });
}
