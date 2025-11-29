import 'package:remote_coffee_image_api/coffee_image_api.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';
import 'package:very_good_coffee/app/app.dart';
import 'package:very_good_coffee/bootstrap.dart';

Future<void> main() async {
  final coffeeImageApiClient = CoffeeImageApiClient();
  final remoteCoffeeImageRepository = RemoteCoffeeImageRepository(
    apiClient: coffeeImageApiClient,
  );

  await bootstrap(
    () => App(remoteCoffeeImageRepository: remoteCoffeeImageRepository),
  );
}
