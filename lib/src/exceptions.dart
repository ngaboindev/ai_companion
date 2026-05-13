/// Base type for every error thrown by ai_companion.
///
/// Sealed so callers can exhaustively switch on failure modes when
/// rendering UI for network, server, and protocol problems.
sealed class CompanionException implements Exception {
  const CompanionException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// The server returned a protocol version this client does not support.
///
/// Indicates a client/server version skew. There is no safe automatic
/// recovery; callers should prompt the user to update the app.
final class ProtocolVersionMismatchException extends CompanionException {
  const ProtocolVersionMismatchException({
    required this.expected,
    required this.received,
  }) : super(
         'Protocol version mismatch: expected "$expected", received "$received".',
       );

  final String expected;
  final String received;
}

/// The request never reached the server, or the response could not be
/// decoded (network failure, timeout, malformed body).
final class TransportException extends CompanionException {
  const TransportException(super.message, {this.cause});

  final Object? cause;
}

/// The server responded with a non-2xx status. The raw body is retained
/// for diagnostics.
final class ServerErrorException extends CompanionException {
  const ServerErrorException(
    super.message, {
    required this.statusCode,
    this.body,
  });

  final int statusCode;
  final String? body;
}
