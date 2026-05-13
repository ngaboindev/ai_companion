import 'package:meta/meta.dart';

/// Something the server has asked the client to do on the user's behalf.
///
/// Sealed: every concrete subtype is handled exhaustively by the action
/// executor. Adding a new action means adding a subtype and a branch in
/// [CompanionAction.fromJson].
@immutable
sealed class CompanionAction {
  const CompanionAction();

  /// Dispatches on the `type` discriminator. Throws [FormatException] on
  /// unknown types so client/server drift is detected immediately rather
  /// than silently ignored.
  factory CompanionAction.fromJson(Map<String, Object?> json) {
    final type = json['type'];
    return switch (type) {
      'tap' => TapAction.fromJson(json),
      'setText' => SetTextAction.fromJson(json),
      'navigate' => NavigateAction.fromJson(json),
      'goBack' => GoBackAction.fromJson(json),
      _ => throw FormatException('Unknown CompanionAction type: $type'),
    };
  }

  Map<String, Object?> toJson();
}

final class TapAction extends CompanionAction {
  const TapAction({required this.actionId});

  factory TapAction.fromJson(Map<String, Object?> json) =>
      TapAction(actionId: json['actionId']! as String);

  final String actionId;

  @override
  Map<String, Object?> toJson() => {'type': 'tap', 'actionId': actionId};
}

final class SetTextAction extends CompanionAction {
  const SetTextAction({required this.actionId, required this.text});

  factory SetTextAction.fromJson(Map<String, Object?> json) => SetTextAction(
    actionId: json['actionId']! as String,
    text: json['text']! as String,
  );

  final String actionId;
  final String text;

  @override
  Map<String, Object?> toJson() => {
    'type': 'setText',
    'actionId': actionId,
    'text': text,
  };
}

final class NavigateAction extends CompanionAction {
  const NavigateAction({required this.route});

  factory NavigateAction.fromJson(Map<String, Object?> json) =>
      NavigateAction(route: json['route']! as String);

  final String route;

  @override
  Map<String, Object?> toJson() => {'type': 'navigate', 'route': route};
}

final class GoBackAction extends CompanionAction {
  const GoBackAction();

  factory GoBackAction.fromJson(Map<String, Object?> json) =>
      const GoBackAction();

  @override
  Map<String, Object?> toJson() => {'type': 'goBack'};
}
