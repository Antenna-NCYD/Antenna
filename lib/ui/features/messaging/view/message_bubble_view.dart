import 'package:flutter/material.dart';

import '../../../extension/date_formatting.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/themes/app_text_styles.dart';
import '../../../core/widgets/default_avatar.dart';
import '../view_models/message_bubbles.dart';
import 'message_bubble.dart';

class MessageBubbleView extends StatelessWidget {
  const MessageBubbleView({
    super.key,
    required this.bubbles,
    required this.senderName,
    required this.isGroup,
  });

  final MessageBubbles bubbles;
  final String senderName;
  final bool isGroup;

  /// Shows sender's info next to the chat bubble when in group chats
  bool get _showsSender => isGroup && !bubbles.isMine;

  @override
  Widget build(BuildContext context) {
    final content = _MessageBubble(
      bubbles: bubbles,
      senderName: _showsSender ? senderName : null,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.compact),
      child: _showsSender
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.small,
              children: [
                DefaultAvatar(
                  name: senderName,
                  id: bubbles.senderId,
                  radius: AppSizes.avatarMedium,
                ),
                Flexible(child: content),
              ],
            )
          : Align(
              alignment: bubbles.isMine
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: content,
            ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.bubbles, required this.senderName});

  final MessageBubbles bubbles;

  /// Shown when the chat is from group member and when the chat is not ours. Otherwise it's null
  final String? senderName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedLabel = theme.textTheme.labelSmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: bubbles.isMine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      spacing: AppSpacing.micro,
      children: [
        if (senderName case final name?)
          Text(
            name,
            style: theme.textTheme.labelMedium
                ?.merge(AppTextStyles.emphasis)
                .copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        for (final message in bubbles.messages)
          MessageBubble(message: message, isMine: bubbles.isMine),
        Text(
          context.formatTime(bubbles.messages.last.sentAt),
          style: mutedLabel,
        ),
      ],
    );
  }
}
