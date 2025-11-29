import 'package:flutter_test/flutter_test.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';
import 'package:very_good_coffee/app/app.dart';
import 'package:very_good_coffee/random_coffee_image/view/random_coffee_image_page.dart';

void main() {
  group('App', () {
    testWidgets('renders RandomCoffeeImagePage', (tester) async {
      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          App(
            remoteCoffeeImageRepository: _FakeRemoteCoffeeImageRepository(),
            localCoffeeImageRepository: _FakeLocalCoffeeImageRepository(),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(RandomCoffeeImagePage), findsOneWidget);
      });
    });
  });
}

class _FakeRemoteCoffeeImageRepository implements RemoteCoffeeImageRepository {
  @override
  Future<String> fetchRandomCoffeeImageUrl() async => 'https://example.com';
}

class _FakeLocalCoffeeImageRepository implements LocalCoffeeImageRepository {
  @override
  Future<void> deleteFavorite(FavoriteCoffeeModel favorite) async {}

  @override
  @override
  Future<List<FavoriteCoffeeModel>> fetchFavorites() async => const [];

  @override
  Future<FavoriteCoffeeModel?> findFavoriteBySourceUrl(
    String sourceUrl,
  ) async => null;

  @override
  Future<FavoriteCoffeeModel> saveFavorite(String imageUrl) async {
    return FavoriteCoffeeModel(
      imagePath: imageUrl,
      sourceUrl: imageUrl,
    );
  }

  @override
  Future<void> dispose() async {}
}
