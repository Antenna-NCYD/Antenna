import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_spacing.dart';

class MessageInput extends StatelessWidget {
  const MessageInput({
    super.key,
    required this.controller,
    required this.maxLength,
    required this.onSend,
  });

  static const int minVisibleLines = 1;
  static const int maxVisibleLines = 5;

  final TextEditingController controller;
  final int maxLength;
  final VoidCallback onSend;

  void _sendFromKeyboard(String _) => onSend();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.compact),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                maxLength: maxLength,
                minLines: minVisibleLines,
                maxLines: maxVisibleLines,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.send,
                onSubmitted: _sendFromKeyboard,
                decoration: InputDecoration(
                  hintText: l10n.messageInputHint,
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
            IconButton(
              onPressed: onSend,
              icon: const Icon(Icons.send),
              tooltip: l10n.sendMessageTooltip,
            ),
          ],
        ),
      ),
    );
  }
}
