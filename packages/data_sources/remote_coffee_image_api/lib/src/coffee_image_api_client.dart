import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:remote_coffee_image_api/src/exceptions.dart';

/// Client implementation for the Coffee REST API.
class CoffeeImageApiClient {
  /// Creates a client object to access the Coffee REST API.
  CoffeeImageApiClient({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  static const String _coffeeApiUrl =
      'https://coffee.alexflipnote.dev/random.json';

  /// Returns a random Coffee image URL.
  Future<String> fetchRandomCoffeeImageUrl() async {
    http.Response response;

    try {
      response = await _httpClient.get(Uri.parse(_coffeeApiUrl));
    } on SocketException {
      throw NoConnectionException();
    } catch (_) {
      throw HttpException();
    }

    if (response.statusCode != 200) {
      throw HttpRequestFailure(response.statusCode);
    }

    try {
      final json = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      return json['file'].toString();
    } catch (_) {
      throw JsonDecodeException();
    }
  }
}
