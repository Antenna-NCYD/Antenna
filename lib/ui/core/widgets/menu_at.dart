import 'package:flutter/material.dart';

/// Shows [items] at [position], or at the center of [context]'s widget.
///
/// The menu returns no value: each item does its work in its own `onTap`.
Future<void> showMenuAt(
  BuildContext context, {
  required List<PopupMenuEntry<void>> items,
  Offset? position,
}) {
  final box = context.findRenderObject() as RenderBox;
  final origin = position ?? box.localToGlobal(box.size.center(Offset.zero));

  return showMenu<void>(
    context: context,
    position: RelativeRect.fromRect(
      origin & Size.zero,
      Offset.zero & MediaQuery.sizeOf(context),
    ),
    popUpAnimationStyle: AnimationStyle.noAnimation,
    items: items,
  );
}
