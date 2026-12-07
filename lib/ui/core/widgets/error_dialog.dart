import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../themes/app_colors.dart';

Future<void> showErrorDialog(BuildContext context, String message) {
  return showDialog<void>(
    context: context,
    builder: (_) => ErrorDialog(message: message),
  );
}

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({super.key, required this.message});

  final String message;

  Color? _backgroundColor(Set<WidgetState> states) {
    return states.contains(WidgetState.hovered)
        ? AppColors.dialogButtonHoverBackground
        : Colors.transparent;
  }

  Color? _foregroundColor(Set<WidgetState> states) {
    return states.contains(WidgetState.hovered)
        ? Colors.white
        : AppColors.dialogButtonText;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      content: Text(message, textAlign: TextAlign.center),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.resolveWith(_backgroundColor),
            foregroundColor: WidgetStateProperty.resolveWith(_foregroundColor),
          ),
          child: Text(l10n.closeButtonLabel),
        ),
      ],
    );
  }
}
