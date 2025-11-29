/// Thrown when a generic HTTP exception occurs.
class HttpException implements Exception {}

/// Thrown when an HTTP request fails with a non-success status code.
class HttpRequestFailure implements Exception {
  /// Creates a [HttpRequestFailure] with the given [statusCode].
  const HttpRequestFailure(this.statusCode);

  /// The status code of the response.
  final int statusCode;
}

/// Thrown when the client is unable to establish a connection.
class NoConnectionException implements Exception {}

/// Thrown when an error occurs while decoding the response body.
class JsonDecodeException implements Exception {}

/// Thrown when an error occurs while deserializing the response body.
class JsonDeserializationException implements Exception {}
