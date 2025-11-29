import 'dart:async';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Signature for a callback executed when the database is first created.
typedef DatabaseOnCreate =
    FutureOr<void> Function(
      Database db,
      int version,
    );

/// Immutable configuration values for [SqfliteDatabase].
class SqfliteDatabaseConfig {
  /// Creates a configuration describing database name, version, and callbacks.
  const SqfliteDatabaseConfig({
    required this.name,
    required this.version,
    this.onCreate,
  });

  /// Database file name.
  final String name;

  /// Schema version stored with the database.
  final int version;

  /// Callback executed after the database is created.
  final DatabaseOnCreate? onCreate;
}

/// Convenience wrapper around `sqflite` offering simple CRUD helpers.
class SqfliteDatabase {
  /// Creates a [SqfliteDatabase] using the provided [config].
  SqfliteDatabase({required SqfliteDatabaseConfig config}) : _config = config;

  final SqfliteDatabaseConfig _config;
  Database? _database;

  /// Lazily opens and caches the underlying database.
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _open();
    return _database!;
  }

  /// Closes the current database connection.
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }

  /// Inserts [values] into [table].
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    final db = await database;
    return db.insert(
      table,
      values,
      conflictAlgorithm: conflictAlgorithm,
    );
  }

  /// Runs a `SELECT` query against [table].
  Future<List<Map<String, Object?>>> query(
    String table, {
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
  }) async {
    final db = await database;
    return db.query(
      table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
    );
  }

  /// Deletes rows in [table] that match [where].
  Future<int> delete(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await database;
    return db.delete(
      table,
      where: where,
      whereArgs: whereArgs,
    );
  }

  Future<Database> _open() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final dbPath = path.join(documentsDirectory.path, _config.name);
    return openDatabase(
      dbPath,
      version: _config.version,
      onCreate: _config.onCreate,
    );
  }
}
