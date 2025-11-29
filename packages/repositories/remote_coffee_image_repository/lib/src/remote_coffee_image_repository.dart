import 'package:remote_coffee_image_api/coffee_image_api.dart';

/// A repository that fetches coffee image URLs from a remote API.
class RemoteCoffeeImageRepository {
  /// Creates a [RemoteCoffeeImageRepository]
  /// with the given [CoffeeImageApiClient].
  const RemoteCoffeeImageRepository({
    required CoffeeImageApiClient apiClient,
  }) : _apiClient = apiClient;

  final CoffeeImageApiClient _apiClient;

  /// Fetches a random coffee image URL from the remote API.
  Future<String> fetchRandomCoffeeImageUrl() async {
    return _apiClient.fetchRandomCoffeeImageUrl();
  }
}
