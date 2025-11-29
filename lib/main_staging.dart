import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:remote_coffee_image_api/coffee_image_api.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';
import 'package:sqflite_database/sqflite_database.dart';
import 'package:very_good_coffee/app/app.dart';
import 'package:very_good_coffee/bootstrap.dart';

Future<void> main() async {
  final coffeeImageApiClient = CoffeeImageApiClient();
  final remoteCoffeeImageRepository = RemoteCoffeeImageRepository(
    apiClient: coffeeImageApiClient,
  );

  final sqfliteDatabase = SqfliteDatabase(
    config: const SqfliteDatabaseConfig(
      name: FavoriteCoffeesSchema.databaseName,
      version: FavoriteCoffeesSchema.version,
      onCreate: FavoriteCoffeesSchema.onCreate,
    ),
  );

  final localCoffeeImageRepository = LocalCoffeeImageRepository(
    database: sqfliteDatabase,
  );

  await bootstrap(
    () => App(
      remoteCoffeeImageRepository: remoteCoffeeImageRepository,
      localCoffeeImageRepository: localCoffeeImageRepository,
    ),
  );
}
