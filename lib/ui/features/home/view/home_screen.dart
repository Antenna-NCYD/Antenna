import 'package:flutter/material.dart';

import '../../../../domain/models/conversation.dart';
import '../../../../domain/models/conversation_preview.dart';
import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/empty_state.dart';
import '../../messaging/view/messages_screen.dart';
import '../../messaging/view_models/messages_view_model.dart';
import '../view_models/conversations_view_model.dart';
import 'conversation_tile.dart';
import 'group_selection_form.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.viewModel});

  final ConversationsViewModel viewModel;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  MessagesViewModel? _selected;

  ConversationsViewModel get _viewModel => widget.viewModel;

  MessagesScreen _messagesScreen(
    MessagesViewModel messagesViewModel,
    VoidCallback close,
  ) {
    final conversation = messagesViewModel.conversation;

    return MessagesScreen(
      key: ValueKey(conversation.id),
      viewModel: messagesViewModel,
      onClose: close,
      onLeave: () {
        close();
        _leave(conversation);
      },
      onAddPeople: conversation.isGroup
          ? () => _addToGroup(conversation)
          : null,
    );
  }

  void _openInPane(Conversation conversation) {
    setState(() => _selected = _viewModel.openMessages(conversation));
  }

  void _openFullScreen(Conversation conversation) {
    final messagesViewModel = _viewModel.openMessages(conversation);

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (routeContext) => _messagesScreen(
          messagesViewModel,
          () => Navigator.maybePop(routeContext),
        ),
      ),
    );
  }

  Future<void> _leave(Conversation conversation) {
    if (_selected?.conversation.id == conversation.id) {
      setState(() => _selected = null);
    }
    return _viewModel.leave(conversation);
  }

  Future<void> _createGroup() async {
    final selection = await showCreateGroup(
      context,
      contacts: _viewModel.getContacts(),
    );
    if (selection == null) return;
    await _viewModel.createGroup(selection.name, selection.peerIds);
  }

  Future<void> _addToGroup(Conversation group) async {
    final peerIds = await showAddPeople(
      context,
      contacts: _viewModel.getContacts(),
    );
    if (peerIds == null) return;
    await _viewModel.inviteToGroup(group, peerIds);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final split = constraints.maxWidth >= AppLayout.splitViewMinWidth;
        final selected = _selected;
        final list = _ConversationList(
          viewModel: _viewModel,
          selectedId: split ? selected?.conversation.id : null,
          onOpen: split ? _openInPane : _openFullScreen,
          onLeave: _leave,
          onCreateGroup: _createGroup,
        );

        if (!split) return list;

        return Row(
          children: [
            SizedBox(width: AppLayout.listPaneWidth, child: list),
            const VerticalDivider(width: AppSizes.dividerThickness),
            Expanded(
              child: selected == null
                  ? EmptyState(
                      icon: Icons.chat_bubble_outline,
                      title: context.l10n.noConversationSelected,
                    )
                  : _messagesScreen(
                      selected,
                      () => setState(() => _selected = null),
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _ConversationList extends StatelessWidget {
  const _ConversationList({
    required this.viewModel,
    required this.selectedId,
    required this.onOpen,
    required this.onLeave,
    required this.onCreateGroup,
  });

  final ConversationsViewModel viewModel;
  final String? selectedId;
  final ValueChanged<Conversation> onOpen;
  final ValueChanged<Conversation> onLeave;
  final VoidCallback onCreateGroup;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actionsPadding: const EdgeInsets.only(right: AppSpacing.small),
        actions: [
          IconButton(
            onPressed: onCreateGroup,
            icon: const Icon(Icons.group_add_outlined),
            tooltip: l10n.newGroupTooltip,
          ),
        ],
      ),
      body: StreamBuilder<List<ConversationPreview>>(
        stream: viewModel.previews,
        builder: (context, snapshot) {
          final previews = snapshot.data ?? const <ConversationPreview>[];

          if (previews.isEmpty) {
            return EmptyState(
              icon: Icons.chat_bubble_outline,
              title: l10n.noConversationsYet,
              hint: l10n.noConversationsHint,
            );
          }

          return ListView.builder(
            itemCount: previews.length,
            itemBuilder: (context, index) {
              final conversation = previews[index].conversation;

              return ConversationTile(
                preview: previews[index],
                connectionStatus: viewModel.statusOf(conversation),
                selected: conversation.id == selectedId,
                onOpen: () => onOpen(conversation),
                onLeave: () => onLeave(conversation),
              );
            },
          );
        },
      ),
    );
  }
}
