import 'package:meta/meta.dart';

import 'transport.dart';

/// Configuration for an [AiCompanion].
///
/// Auth is opt-in via either [bearerToken] (static) or [headers]
/// (rebuilt per request, for refreshing tokens). Specifying both is a
/// programmer error and asserts in debug.
///
/// [transport] takes precedence over [serverUrl] and auth when provided,
/// allowing fakes in widget tests and alternative implementations.
@immutable
class AiCompanionConfig {
  const AiCompanionConfig({
    required this.serverUrl,
    this.bearerToken,
    this.headers,
    this.requestTimeout = const Duration(seconds: 30),
    this.transport,
  }) : assert(
         bearerToken == null || headers == null,
         'Specify bearerToken or headers, not both.',
       );

  final Uri serverUrl;
  final String? bearerToken;
  final Future<Map<String, String>> Function()? headers;
  final Duration requestTimeout;
  final CompanionTransport? transport;

  CompanionTransport resolveTransport() {
    if (transport != null) return transport!;
    return HttpTransport(
      serverUrl: serverUrl,
      timeout: requestTimeout,
      headers: _resolveHeaders(),
    );
  }

  Future<Map<String, String>> Function()? _resolveHeaders() {
    if (headers != null) return headers;
    final token = bearerToken;
    if (token == null) return null;
    return () async => {'authorization': 'Bearer $token'};
  }
}
