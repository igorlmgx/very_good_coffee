import 'package:sqflite/sqflite.dart';

/// Schema metadata for the favorite coffees table.
class FavoriteCoffeesSchema {
  const FavoriteCoffeesSchema._();

  /// Database file name.
  static const databaseName = 'very_good_coffee.db';

  /// Table name used for storing favorites.
  static const tableName = 'favorite_coffees';

  /// Schema version for the favorites table.
  static const version = 1;

  /// SQL statement that creates the favorites table.
  static const createTable =
      '''
    CREATE TABLE $tableName(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      image_path TEXT NOT NULL,
      source_url TEXT NOT NULL
    )
  ''';

  /// Executes the create table statement.
  static Future<void> onCreate(Database db, int version) async {
    await db.execute(createTable);
  }
}
