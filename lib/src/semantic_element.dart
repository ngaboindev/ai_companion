import 'package:meta/meta.dart';

/// JSON-friendly description of one widget visible on screen.
///
/// The semantics walker produces a tree of these for every frame it
/// inspects. The shape is the wire contract with the server — fields
/// stay primitive types on purpose.
///
/// `actionId` is what the server addresses when it wants the client to
/// interact with an element; elements without an `actionId` are
/// non-interactive.
@immutable
class SemanticElement {
  const SemanticElement({
    required this.id,
    required this.type,
    this.text,
    this.actionId,
    this.bounds,
    this.children = const [],
  });

  factory SemanticElement.fromJson(Map<String, Object?> json) {
    final boundsJson = json['bounds'] as Map<String, Object?>?;
    final childrenJson = json['children'] as List<Object?>? ?? const [];
    return SemanticElement(
      id: json['id']! as String,
      type: json['type']! as String,
      text: json['text'] as String?,
      actionId: json['actionId'] as String?,
      bounds: boundsJson == null ? null : SemanticBounds.fromJson(boundsJson),
      children: childrenJson
          .map((c) => SemanticElement.fromJson(c! as Map<String, Object?>))
          .toList(growable: false),
    );
  }

  final String id;
  final String type;
  final String? text;
  final String? actionId;
  final SemanticBounds? bounds;
  final List<SemanticElement> children;

  Map<String, Object?> toJson() => {
    'id': id,
    'type': type,
    if (text != null) 'text': text,
    if (actionId != null) 'actionId': actionId,
    if (bounds != null) 'bounds': bounds!.toJson(),
    if (children.isNotEmpty)
      'children': children.map((c) => c.toJson()).toList(growable: false),
  };
}

/// Logical-pixel rectangle in screen coordinates.
@immutable
class SemanticBounds {
  const SemanticBounds({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  factory SemanticBounds.fromJson(Map<String, Object?> json) => SemanticBounds(
    x: (json['x']! as num).toDouble(),
    y: (json['y']! as num).toDouble(),
    width: (json['width']! as num).toDouble(),
    height: (json['height']! as num).toDouble(),
  );

  final double x;
  final double y;
  final double width;
  final double height;

  Map<String, Object?> toJson() => {
    'x': x,
    'y': y,
    'width': width,
    'height': height,
  };
}
