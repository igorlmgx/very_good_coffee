import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_database/sqflite_database.dart';

class _FakePathProviderPlatform extends PathProviderPlatform {
  @override
  Future<String?> getApplicationDocumentsPath() async {
    final directory = await Directory.systemTemp.createTemp('sqflite_test');
    return directory.path;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  setUpAll(() {
    PathProviderPlatform.instance = _FakePathProviderPlatform();
  });

  group('SqfliteDatabase', () {
    late SqfliteDatabase database;

    setUp(() {
      database = SqfliteDatabase(
        config: SqfliteDatabaseConfig(
          name: 'test_${DateTime.now().microsecondsSinceEpoch}.db',
          version: 1,
          onCreate: (db, version) async {
            await db.execute('''
              CREATE TABLE test_table(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                value TEXT NOT NULL
              )
            ''');
          },
        ),
      );
    });

    tearDown(() async {
      await database.close();
    });

    test('inserts and reads values', () async {
      final insertedId = await database.insert(
        'test_table',
        {'value': 'test value'},
      );

      final rows = await database.query(
        'test_table',
        where: 'id = ?',
        whereArgs: [insertedId],
      );

      expect(rows, hasLength(1));
      expect(rows.single['value'], equals('test value'));
    });
  });
}
