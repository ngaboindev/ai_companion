import 'package:flutter/foundation.dart';

import 'config.dart';
import 'exceptions.dart';
import 'transport.dart';
import 'wire.dart';

/// Owns the chat transcript and drives one round-trip at a time.
///
/// Held inside an [AiCompanion]; descendants reach it through
/// `AiCompanion.of(context).controller`. It's a [ChangeNotifier], so
/// consumers should listen via [ListenableBuilder] rather than reading
/// fields directly during build.
///
/// [send] does not rethrow: failures are recorded on [lastError] so UI
/// code can render errors declaratively without try/catch.
class AiCompanionController extends ChangeNotifier {
  AiCompanionController({required AiCompanionConfig config})
    : _transport = config.resolveTransport(),
      _sessionId = _newSessionId();

  final CompanionTransport _transport;
  final List<CompanionMessage> _messages = [];
  String _sessionId;
  bool _isLoading = false;
  CompanionException? _lastError;

  List<CompanionMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  String get sessionId => _sessionId;
  CompanionException? get lastError => _lastError;

  Future<void> send(String userMessage) async {
    if (_isLoading) return;

    _messages.add(
      CompanionMessage(
        role: CompanionMessageRole.user,
        content: userMessage,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    _isLoading = true;
    _lastError = null;
    notifyListeners();

    try {
      final response = await _transport.send(
        CompanionRequest(
          sessionId: _sessionId,
          messages: List.of(_messages),
          // TODO: replace with semantics walker output.
          context: const CompanionContext(),
        ),
      );
      _messages.add(response.message);
    } on CompanionException catch (e) {
      _lastError = e;
    } catch (e) {
      _lastError = TransportException('Unexpected error.', cause: e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void startNewSession() {
    _messages.clear();
    _sessionId = _newSessionId();
    _lastError = null;
    notifyListeners();
  }

  static String _newSessionId() =>
      DateTime.now().microsecondsSinceEpoch.toRadixString(36);
}
