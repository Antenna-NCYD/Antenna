import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/messages_repository.dart';
import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/conversation.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_spacing.dart';
import '../../messaging/view/messages_screen.dart';
import '../../messaging/view_models/messages_view_model.dart';
import '../view_models/conversations_view_model.dart';
import 'conversation_tile.dart';
import 'group_dialog.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.viewModel});

  final ConversationsViewModel viewModel;

  Future<void> _openConversation(
    BuildContext context,
    Conversation conversation,
  ) async {
    final messagesRepository = context.read<MessagesRepository>();
    final profile = await context.read<ProfileRepository>().getProfile();
    if (!context.mounted || profile == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MessagesScreen(
          viewModel: MessagesViewModel(
            messagesRepository,
            conversation,
            profile.peerId,
          ),
        ),
      ),
    );
  }

  Future<GroupSelection?> _askGroupSelection(
    BuildContext context, {
    required bool shouldAskName,
  }) async {
    final contacts = await viewModel.getContacts();
    if (!context.mounted) return null;

    return showDialog<GroupSelection>(
      context: context,
      builder: (_) =>
          GroupDialog(contacts: contacts, shouldAskName: shouldAskName),
    );
  }

  Future<void> _createGroup(BuildContext context) async {
    final selection = await _askGroupSelection(context, shouldAskName: true);
    if (selection == null) return;
    await viewModel.createGroup(selection.name, selection.peerIds);
  }

  Future<void> _addToGroup(BuildContext context, Conversation group) async {
    final selection = await _askGroupSelection(context, shouldAskName: false);
    if (selection == null) return;
    await viewModel.inviteToGroup(group, selection.peerIds);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _createGroup(context),
        tooltip: l10n.newGroupTooltip,
        child: const Icon(Icons.group_add),
      ),
      body: Column(
        children: [
          const SizedBox(height: AppSpacing.large),
          Expanded(
            child: StreamBuilder<List<Conversation>>(
              stream: viewModel.watchConversations(),
              builder: (context, conversationsSnapshot) {
                final conversations =
                    conversationsSnapshot.data ?? const <Conversation>[];

                return StreamBuilder<Map<String, int>>(
                  stream: viewModel.watchUnreadCounts(),
                  builder: (context, unreadSnapshot) {
                    final unreadCounts =
                        unreadSnapshot.data ?? const <String, int>{};

                    return ListView.builder(
                      padding: const EdgeInsets.only(right: AppSpacing.compact),
                      itemCount: conversations.length,
                      itemBuilder: (context, index) {
                        final conversation = conversations[index];

                        return ConversationTile(
                          conversation: conversation,
                          unreadCount: unreadCounts[conversation.id] ?? 0,
                          connectionStatus: viewModel.watchConnectionStatus(
                            conversation,
                          ),
                          onOpen: () =>
                              _openConversation(context, conversation),
                          onLeave: () => viewModel.leave(conversation),
                          onAddPeople: () => _addToGroup(context, conversation),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
