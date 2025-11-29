import 'package:flutter_test/flutter_test.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';

void main() {
  group('FavoriteCoffeeModel', () {
    test('converts to and from map correctly', () {
      const model = FavoriteCoffeeModel(
        id: 1,
        imagePath: '/tmp/coffee.jpg',
        sourceUrl: 'https://example.com/coffee.jpg',
      );

      final map = model.toMap();
      final restored = FavoriteCoffeeModel.fromMap(map);

      expect(restored, equals(model));
    });
  });
}
