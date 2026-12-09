import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shortcut: pressing escape goes back.
class GoBackOnEscape extends StatelessWidget {
  const GoBackOnEscape({
    super.key,
    required this.onEscape,
    required this.child,
  });

  final VoidCallback onEscape;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): onEscape},
      child: child,
    );
  }
}
