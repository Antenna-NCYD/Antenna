import 'package:flutter/material.dart';

import '../../../../domain/models/conversation.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/l10n_context.dart';

String leaveActionLabel(AppLocalizations l10n, Conversation conversation) =>
    conversation.isGroup ? l10n.leaveGroupAction : l10n.removeContactAction;

Future<bool> confirmLeaveConversation(
  BuildContext context,
  Conversation conversation,
) async {
  final l10n = context.l10n;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(
        conversation.isGroup ? l10n.leaveGroupTitle : l10n.removeContactTitle,
      ),
      content: Text(conversation.displayName),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(leaveActionLabel(l10n, conversation)),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
