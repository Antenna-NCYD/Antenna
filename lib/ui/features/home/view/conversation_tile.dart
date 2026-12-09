import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../data/rust/api/model/peer_connection_status.dart';
import '../../../../domain/models/conversation_preview.dart';
import '../../../../domain/models/last_message.dart';
import '../../../../utils/connection_status.dart';
import '../../../../utils/date_time_extensions.dart';
import '../../../extension/date_formatting.dart';
import '../../../extension/l10n_context.dart';
import '../../../../utils/widgets/platform.dart';
import '../../../core/themes/app_colors.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/themes/app_text_styles.dart';
import '../../../core/themes/surface_colors.dart';
import '../../../core/widgets/default_avatar.dart';
import '../../../core/widgets/menu_at.dart';
import '../../../core/widgets/single_line_text.dart';
import '../../../core/widgets/avatar_status_indicator.dart';
import '../../../../utils/widgets/leave_conversation_dialog.dart';

class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.preview,
    required this.connectionStatus,
    required this.selected,
    required this.onOpen,
    required this.onLeave,
  });

  final ConversationPreview preview;
  final ValueListenable<PeerConnectionStatus>? connectionStatus;
  final bool selected;
  final VoidCallback onOpen;
  final VoidCallback onLeave;

  String _formatTime(BuildContext context, DateTime sentAt) =>
      sentAt.isSameDayAs(DateTime.now())
      ? context.formatTime(sentAt)
      : context.formatShortDate(sentAt);

  void _showMenu(BuildContext context, Offset? position) {
    showMenuAt(
      context,
      position: position,
      items: [
        PopupMenuItem<void>(
          onTap: () => _confirmLeave(context),
          child: Row(
            spacing: AppSpacing.compact,
            children: [
              const Icon(
                Icons.logout_outlined,
                size: AppSizes.iconMedium,
                color: AppColors.destructive,
              ),
              Text(
                leaveActionLabel(context.l10n, preview.conversation),
                style: AppTextStyles.destructive,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _confirmLeave(BuildContext context) async {
    if (await confirmLeaveConversation(context, preview.conversation)) {
      onLeave();
    }
  }

  Widget _avatar(BuildContext context) {
    final name = preview.conversation.displayName;
    final status = connectionStatus;
    final id = preview.conversation.destinationId;
    if (status == null) return DefaultAvatar(name: name, id: id);

    return ValueListenableBuilder(
      valueListenable: status,
      builder: (context, value, _) => AvatarStatusIndicator(
        name: name,
        id: id,
        statusColor: value.color,
        ringColor: selected ? context.softSurface : null,
      ),
    );
  }

  Widget _trailing(BuildContext context, LastMessage lastMessage) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: AppSpacing.extraSmall,
      children: [
        Text(
          _formatTime(context, lastMessage.sentAt),
          style: Theme.of(context).textTheme.labelSmall,
        ),
        if (preview.unreadCount > 0) Badge.count(count: preview.unreadCount),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final lastMessage = preview.lastMessage;
    final tile = GestureDetector(
      onSecondaryTapDown: (details) =>
          _showMenu(context, details.globalPosition),
      child: ListTile(
        selected: selected,
        selectedTileColor: context.softSurface,
        selectedColor: Theme.of(context).colorScheme.onSurface,
        leading: _avatar(context),
        title: SingleLineText(preview.conversation.displayName),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.extraSmall,
        ),
        subtitle: lastMessage == null
            ? null
            : SingleLineText(
                lastMessage.content,
                style: preview.unreadCount > 0 ? AppTextStyles.emphasis : null,
              ),
        trailing: lastMessage == null ? null : _trailing(context, lastMessage),
        onTap: onOpen,
        onLongPress: () => _showMenu(context, null),
      ),
    );

    if (isDesktop) return tile;

    return Dismissible(
      key: Key(preview.conversation.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) =>
          confirmLeaveConversation(context, preview.conversation),
      onDismissed: (_) => onLeave(),
      background: const ColoredBox(
        color: AppColors.destructive,
        child: Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(right: AppSpacing.large),
            child: Icon(Icons.logout_outlined, color: AppColors.onDestructive),
          ),
        ),
      ),
      child: tile,
    );
  }
}
