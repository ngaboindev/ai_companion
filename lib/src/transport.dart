import 'package:http/http.dart' as http;

import 'wire.dart';

/// Request/response channel between the client and a companion server.
///
/// Abstract so the controller has no dependency on HTTP. Implementations
/// own serialization, transport errors, and protocol-version validation,
/// and must map failures onto the [CompanionException] hierarchy.
abstract class CompanionTransport {
  const CompanionTransport();

  Future<CompanionResponse> send(CompanionRequest request);
}

/// Default transport. Posts JSON to `<serverUrl>/companion/v1/chat`.
///
/// [client] is injectable for tests. [headers] is rebuilt per request so
/// short-lived tokens can be refreshed without recreating the transport.
class HttpTransport extends CompanionTransport {
  HttpTransport({
    required this.serverUrl,
    required this.timeout,
    this.headers,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final Uri serverUrl;
  final Duration timeout;
  final Future<Map<String, String>> Function()? headers;
  final http.Client _client;

  @override
  Future<CompanionResponse> send(CompanionRequest request) async {
    // TODO: implement the HTTP round-trip. Map TimeoutException and
    // SocketException to TransportException, non-2xx to
    // ServerErrorException, decode failures to TransportException, and
    // reject responses whose protocolVersion differs from
    // kCompanionProtocolVersion.
    return CompanionResponse(
      message: CompanionMessage(
        role: CompanionMessageRole.assistant,
        content:
            'HttpTransport is not implemented yet. '
            'Provide a CompanionTransport on AiCompanionConfig to test '
            'against a real server. Target was $serverUrl.',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  void close() => _client.close();
}
