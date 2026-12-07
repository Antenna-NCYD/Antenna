import 'package:flutter/material.dart';

import '../../../../domain/models/conversation.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_colors.dart';

class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    required this.unreadCount,
    required this.onOpen,
    required this.onLeave,
    required this.onAddPeople,
  });

  final Conversation conversation;
  final int unreadCount;
  final VoidCallback onOpen;
  final VoidCallback onLeave;
  final VoidCallback onAddPeople;

  bool get _isGroup => conversation.type == ConversationType.group;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(conversation.id),
      onDismissed: (_) => onLeave(),
      background: const ColoredBox(color: AppColors.dismissBackground),
      child: ListTile(
        title: Text(conversation.name ?? conversation.destinationId),
        trailing: unreadCount == 0 && !_isGroup
            ? null
            : _ConversationTrailing(
                unreadCount: unreadCount,
                isGroup: _isGroup,
                onAddPeople: onAddPeople,
              ),
        onTap: onOpen,
      ),
    );
  }
}

class _ConversationTrailing extends StatelessWidget {
  const _ConversationTrailing({
    required this.unreadCount,
    required this.isGroup,
    required this.onAddPeople,
  });

  final int unreadCount;
  final bool isGroup;
  final VoidCallback onAddPeople;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (unreadCount > 0) Badge.count(count: unreadCount),
        if (isGroup)
          IconButton(
            icon: const Icon(Icons.person_add),
            tooltip: l10n.addPeople,
            onPressed: onAddPeople,
          ),
      ],
    );
  }
}
