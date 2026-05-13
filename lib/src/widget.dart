import 'package:flutter/widgets.dart';

import 'config.dart';
import 'controller.dart';

/// Installs the companion at the top of an app subtree.
///
/// Descendants pull the controller via [AiCompanion.of]. If [controller]
/// is supplied the caller owns its lifecycle; otherwise one is built from
/// [config] and disposed with the widget.
class AiCompanion extends StatefulWidget {
  const AiCompanion({
    required this.config,
    required this.child,
    this.controller,
    super.key,
  });

  final AiCompanionConfig config;
  final Widget child;
  final AiCompanionController? controller;

  /// Asserts an enclosing [AiCompanion] exists. Use [maybeOf] in code
  /// paths where the companion is optional.
  static AiCompanionScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<AiCompanionScope>();
    assert(scope != null, 'No AiCompanion found in the widget tree.');
    return scope!;
  }

  static AiCompanionScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AiCompanionScope>();

  @override
  State<AiCompanion> createState() => _AiCompanionState();
}

class _AiCompanionState extends State<AiCompanion> {
  late final AiCompanionController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller =
        widget.controller ?? AiCompanionController(config: widget.config);
  }

  @override
  void dispose() {
    if (_ownsController) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AiCompanionScope._(controller: _controller, child: widget.child);
  }
}

/// Inherited handle to the active [AiCompanionController], retrieved via
/// [AiCompanion.of]. Dependents rebuild only when the controller's
/// identity changes; listen to the controller directly for state updates.
class AiCompanionScope extends InheritedWidget {
  const AiCompanionScope._({required this.controller, required super.child});

  final AiCompanionController controller;

  @override
  bool updateShouldNotify(AiCompanionScope oldWidget) =>
      controller != oldWidget.controller;
}
