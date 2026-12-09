import 'package:flutter/material.dart';

import '../../extension/l10n_context.dart';

Future<void> showErrorDialog(BuildContext context, String message) {
  final l10n = context.l10n;

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(l10n.closeButtonLabel),
        ),
      ],
    ),
  );
}
