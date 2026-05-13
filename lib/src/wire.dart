import 'package:meta/meta.dart';

import 'action.dart';
import 'semantic_element.dart';

/// Wire protocol version this client speaks. Echoed on every request and
/// validated on every response; mismatches throw
/// [ProtocolVersionMismatchException].
const String kCompanionProtocolVersion = '1';

@immutable
class CompanionMessage {
  const CompanionMessage({
    required this.role,
    required this.content,
    this.createdAt,
  });

  factory CompanionMessage.fromJson(Map<String, Object?> json) {
    final createdAtRaw = json['createdAt'] as String?;
    return CompanionMessage(
      role: CompanionMessageRole.fromJson(json['role']! as String),
      content: json['content']! as String,
      createdAt: createdAtRaw == null ? null : DateTime.parse(createdAtRaw),
    );
  }

  final CompanionMessageRole role;
  final String content;
  final DateTime? createdAt;

  Map<String, Object?> toJson() => {
    'role': role.toJson(),
    'content': content,
    if (createdAt != null) 'createdAt': createdAt!.toUtc().toIso8601String(),
  };
}

enum CompanionMessageRole {
  user,
  assistant,
  system;

  factory CompanionMessageRole.fromJson(String raw) => switch (raw) {
    'user' => CompanionMessageRole.user,
    'assistant' => CompanionMessageRole.assistant,
    'system' => CompanionMessageRole.system,
    _ => throw FormatException('Unknown CompanionMessageRole: $raw'),
  };

  String toJson() => name;
}

/// Snapshot of what the user is currently looking at.
///
/// Built by the semantics walker and attached to every request so the
/// model can ground its replies in concrete UI state. `extras` is a
/// host-controlled bag for app-specific context (feature flags, user
/// role, locale, etc.).
@immutable
class CompanionContext {
  const CompanionContext({
    this.route,
    this.elements = const [],
    this.extras = const {},
  });

  factory CompanionContext.fromJson(Map<String, Object?> json) {
    final elementsJson = json['elements'] as List<Object?>? ?? const [];
    final extrasJson = json['extras'] as Map<String, Object?>? ?? const {};
    return CompanionContext(
      route: json['route'] as String?,
      elements: elementsJson
          .map((e) => SemanticElement.fromJson(e! as Map<String, Object?>))
          .toList(growable: false),
      extras: Map<String, Object?>.from(extrasJson),
    );
  }

  final String? route;
  final List<SemanticElement> elements;
  final Map<String, Object?> extras;

  Map<String, Object?> toJson() => {
    if (route != null) 'route': route,
    'elements': elements.map((e) => e.toJson()).toList(growable: false),
    if (extras.isNotEmpty) 'extras': extras,
  };
}

@immutable
class CompanionRequest {
  const CompanionRequest({
    required this.sessionId,
    required this.messages,
    required this.context,
    this.protocolVersion = kCompanionProtocolVersion,
  });

  factory CompanionRequest.fromJson(Map<String, Object?> json) {
    final messagesJson = json['messages'] as List<Object?>? ?? const [];
    return CompanionRequest(
      protocolVersion:
          (json['protocolVersion'] as String?) ?? kCompanionProtocolVersion,
      sessionId: json['sessionId']! as String,
      messages: messagesJson
          .map((m) => CompanionMessage.fromJson(m! as Map<String, Object?>))
          .toList(growable: false),
      context: CompanionContext.fromJson(
        json['context']! as Map<String, Object?>,
      ),
    );
  }

  final String protocolVersion;
  final String sessionId;
  final List<CompanionMessage> messages;
  final CompanionContext context;

  Map<String, Object?> toJson() => {
    'protocolVersion': protocolVersion,
    'sessionId': sessionId,
    'messages': messages.map((m) => m.toJson()).toList(growable: false),
    'context': context.toJson(),
  };
}

@immutable
class CompanionResponse {
  const CompanionResponse({
    required this.message,
    this.actions = const [],
    this.protocolVersion = kCompanionProtocolVersion,
  });

  factory CompanionResponse.fromJson(Map<String, Object?> json) {
    final actionsJson = json['actions'] as List<Object?>? ?? const [];
    return CompanionResponse(
      protocolVersion:
          (json['protocolVersion'] as String?) ?? kCompanionProtocolVersion,
      message: CompanionMessage.fromJson(
        json['message']! as Map<String, Object?>,
      ),
      actions: actionsJson
          .map((a) => CompanionAction.fromJson(a! as Map<String, Object?>))
          .toList(growable: false),
    );
  }

  final String protocolVersion;
  final CompanionMessage message;
  final List<CompanionAction> actions;

  Map<String, Object?> toJson() => {
    'protocolVersion': protocolVersion,
    'message': message.toJson(),
    'actions': actions.map((a) => a.toJson()).toList(growable: false),
  };
}
