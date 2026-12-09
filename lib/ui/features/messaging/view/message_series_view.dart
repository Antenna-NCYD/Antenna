import 'package:flutter/material.dart';

import '../../../core/date_formatting.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/themes/app_text_styles.dart';
import '../../../core/widgets/initial_avatar.dart';
import '../view_models/message_series.dart';
import 'message_bubble.dart';

/// A series of bubbles with the sender's name and avatar above the first one
/// (in a group) and the time under the last one.
class MessageSeriesView extends StatelessWidget {
  const MessageSeriesView({
    super.key,
    required this.series,
    required this.senderName,
    required this.isGroup,
  });

  final MessageSeries series;
  final String senderName;
  final bool isGroup;

  bool get _showsSender => isGroup && !series.isMine;

  @override
  Widget build(BuildContext context) {
    final bubbles = _Bubbles(
      series: series,
      senderName: _showsSender ? senderName : null,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.compact),
      child: _showsSender
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.small,
              children: [
                InitialAvatar(
                  name: senderName,
                  id: series.senderId,
                  radius: AppSizes.avatarMedium,
                ),
                Flexible(child: bubbles),
              ],
            )
          : Align(
              alignment: series.isMine
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: bubbles,
            ),
    );
  }
}

class _Bubbles extends StatelessWidget {
  const _Bubbles({required this.series, required this.senderName});

  final MessageSeries series;

  /// Shown above the bubbles when not null.
  final String? senderName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedLabel = theme.textTheme.labelSmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: series.isMine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      spacing: AppSpacing.tight,
      children: [
        if (senderName case final name?)
          Text(
            name,
            style: theme.textTheme.labelMedium
                ?.merge(AppTextStyles.emphasis)
                .copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        for (final message in series.messages)
          MessageBubble(message: message, isMine: series.isMine),
        Text(
          context.formatTime(series.messages.last.sentAt),
          style: mutedLabel,
        ),
      ],
    );
  }
}
