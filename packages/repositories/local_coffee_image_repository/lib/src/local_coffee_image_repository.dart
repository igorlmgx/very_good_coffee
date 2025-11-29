import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:local_coffee_image_repository/src/models/favorite_coffee_model.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_database/sqflite_database.dart';

class FavoriteSaveFailure implements Exception {
  FavoriteSaveFailure(this.message);

  final String message;

  @override
  String toString() => 'FavoriteSaveFailure: $message';
}

class FavoriteDeleteFailure implements Exception {
  FavoriteDeleteFailure(this.message);

  final String message;

  @override
  String toString() => 'FavoriteDeleteFailure: $message';
}

class LocalCoffeeImageRepository {
  LocalCoffeeImageRepository({
    required SqfliteDatabase database,
    http.Client? httpClient,
  }) : _database = database,
       _httpClient = httpClient ?? http.Client();

  final SqfliteDatabase _database;
  final http.Client _httpClient;

  Future<List<FavoriteCoffeeModel>> fetchFavorites() async {
    final rows = await _database.query(
      FavoriteCoffeesSchema.tableName,
      orderBy: 'id DESC',
    );

    return rows.map(FavoriteCoffeeModel.fromMap).toList();
  }

  Future<FavoriteCoffeeModel?> findFavoriteBySourceUrl(String sourceUrl) async {
    final rows = await _database.query(
      FavoriteCoffeesSchema.tableName,
      where: 'source_url = ?',
      whereArgs: [sourceUrl],
    );
    if (rows.isEmpty) {
      return null;
    }
    return FavoriteCoffeeModel.fromMap(rows.first);
  }

  Future<FavoriteCoffeeModel> saveFavorite(String imageUrl) async {
    try {
      final existing = await findFavoriteBySourceUrl(imageUrl);
      if (existing != null) {
        return existing;
      }

      final file = await _downloadAndPersistImage(imageUrl);
      final id = await _database.insert(
        FavoriteCoffeesSchema.tableName,
        {
          'image_path': file.path,
          'source_url': imageUrl,
        },
      );

      return FavoriteCoffeeModel(
        id: id,
        imagePath: file.path,
        sourceUrl: imageUrl,
      );
    } on Object catch (error) {
      throw FavoriteSaveFailure(error.toString());
    }
  }

  Future<void> deleteFavorite(FavoriteCoffeeModel favorite) async {
    try {
      final id = favorite.id;
      if (id != null) {
        await _database.delete(
          FavoriteCoffeesSchema.tableName,
          where: 'id = ?',
          whereArgs: [id],
        );
      }
      final file = File(favorite.imagePath);
      if (file.existsSync()) {
        file.deleteSync();
      }
    } on Object catch (error) {
      throw FavoriteDeleteFailure(error.toString());
    }
  }

  Future<File> _downloadAndPersistImage(String imageUrl) async {
    final response = await _httpClient.get(Uri.parse(imageUrl));
    if (response.statusCode != 200) {
      throw FavoriteSaveFailure(
        'Unable to download image (status ${response.statusCode})',
      );
    }

    final favoritesDirectory = await _favoritesDirectory();
    if (!favoritesDirectory.existsSync()) {
      favoritesDirectory.createSync(recursive: true);
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    
    final fileName = imageUrl.split('/').last;
    
    final filePath = path.join(
      favoritesDirectory.path,
      '${timestamp}_$fileName',
    );

    final file = File(filePath);
    await file.writeAsBytes(response.bodyBytes);
    return file;
  }

  Future<Directory> _favoritesDirectory() async {
    final docs = await getApplicationDocumentsDirectory();
    return Directory(path.join(docs.path, 'favorite_coffees'));
  }

  Future<void> dispose() async {
    await _database.close();
    _httpClient.close();
  }
}
