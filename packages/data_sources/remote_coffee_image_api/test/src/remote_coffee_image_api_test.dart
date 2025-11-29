import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:remote_coffee_image_api/coffee_image_api.dart';
import 'package:remote_coffee_image_api/src/exceptions.dart';

class _MockHttpClient extends Mock implements http.Client {}

void main() {
  setUpAll(() {
    registerFallbackValue(
        Uri.parse('https://coffee.alexflipnote.dev/random.json'));
  });

  group('CoffeeImageApiClient', () {
    late http.Client httpClient;

    setUp(() {
      httpClient = _MockHttpClient();
    });

    CoffeeImageApiClient buildSubject() {
      return CoffeeImageApiClient(httpClient: httpClient);
    }

    test('returns parsed image url on success', () async {
      final responseBody = jsonEncode({'file': 'https://coffee.example/a.jpg'});
      when(
        () => httpClient.get(any()),
      ).thenAnswer(
        (_) async => http.Response(responseBody, 200),
      );

      final result = await buildSubject().fetchRandomCoffeeImageUrl();

      expect(result, equals('https://coffee.example/a.jpg'));
    });

    test('throws NoConnectionException on SocketException', () async {
      when(
        () => httpClient.get(any()),
      ).thenThrow(const SocketException('no internet'));

      expect(
        () => buildSubject().fetchRandomCoffeeImageUrl(),
        throwsA(isA<NoConnectionException>()),
      );
    });

    test('throws HttpException on unexpected client error', () async {
      when(
        () => httpClient.get(any()),
      ).thenThrow(Exception('boom'));

      expect(
        () => buildSubject().fetchRandomCoffeeImageUrl(),
        throwsA(isA<HttpException>()),
      );
    });

    test('throws HttpRequestFailure on non-200 response', () async {
      when(
        () => httpClient.get(any()),
      ).thenAnswer(
        (_) async => http.Response('oops', 500),
      );

      expect(
        () => buildSubject().fetchRandomCoffeeImageUrl(),
        throwsA(
          isA<HttpRequestFailure>().having(
            (failure) => failure.statusCode,
            'statusCode',
            equals(500),
          ),
        ),
      );
    });

    test('throws JsonDecodeException when response cannot be parsed', () async {
      when(
        () => httpClient.get(any()),
      ).thenAnswer(
        (_) async => http.Response('not json', 200),
      );

      expect(
        () => buildSubject().fetchRandomCoffeeImageUrl(),
        throwsA(isA<JsonDecodeException>()),
      );
    });
  });
}
