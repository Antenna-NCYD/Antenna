import 'package:flutter/material.dart';

import '../platform.dart';
import '../themes/app_sizes.dart';

/// A dialog on desktop and wide screens, a bottom sheet otherwise.
Future<T?> showAdaptiveSheet<T>(BuildContext context, {required Widget child}) {
  if (isDesktop || context.isWide) {
    return showDialog<T>(
      context: context,
      animationStyle: AnimationStyle.noAnimation,
      builder: (_) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.dialogWidth),
          child: child,
        ),
      ),
    );
  }

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
      ),
      child: child,
    ),
  );
}
