import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:remote_coffee_image_api/coffee_image_api.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';

class _MockCoffeeImageApiClient extends Mock implements CoffeeImageApiClient {}

void main() {
  group('RemoteCoffeeImageRepository', () {
    test('can be instantiated', () {
      final apiClient = CoffeeImageApiClient();
      expect(
        RemoteCoffeeImageRepository(apiClient: apiClient),
        isNotNull,
      );
    });

    group('fetchRandomCoffeeImageUrl', () {
      late CoffeeImageApiClient apiClient;
      late RemoteCoffeeImageRepository repository;

      setUp(() {
        apiClient = _MockCoffeeImageApiClient();
        repository = RemoteCoffeeImageRepository(apiClient: apiClient);
      });

      test('returns value from api client', () async {
        const url = 'https://coffee.example/b.jpg';
        when(
          () => apiClient.fetchRandomCoffeeImageUrl(),
        ).thenAnswer((_) async => url);

        final result = await repository.fetchRandomCoffeeImageUrl();

        expect(result, equals(url));
        verify(() => apiClient.fetchRandomCoffeeImageUrl()).called(1);
      });

      test('rethrows errors from api client', () async {
        when(
          () => apiClient.fetchRandomCoffeeImageUrl(),
        ).thenThrow(Exception('offline'));

        expect(
          () => repository.fetchRandomCoffeeImageUrl(),
          throwsA(isA<Exception>()),
        );
      });
    });
  });
}
