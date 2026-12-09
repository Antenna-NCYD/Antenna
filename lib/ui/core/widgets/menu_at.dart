import 'package:flutter/material.dart';

/// Shows items at a certain position, or at the center of widget with the help of the context.
///
/// The menu returns no value: each item has its own `onTap`
Future<void> showMenuAt(
  BuildContext context, {
  required List<PopupMenuEntry<void>> items,
  Offset? position,
}) {
  final box = context.findRenderObject() as RenderBox;
  final screen = MediaQuery.sizeOf(context);
  final origin = position ?? box.localToGlobal(box.size.center(Offset.zero));

  return showMenu<void>(
    context: context,
    position: RelativeRect.fromRect(
      Rect.fromLTWH(origin.dx, origin.dy, 0, 0),
      Rect.fromLTWH(0, 0, screen.width, screen.height),
    ),
    popUpAnimationStyle: AnimationStyle.noAnimation,
    items: items,
  );
}
