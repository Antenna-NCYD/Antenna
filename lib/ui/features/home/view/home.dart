import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:antenna/l10n/app_localizations.dart';
import '../../../../data/repositories/messages_repository.dart';
import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/contact.dart';
import '../../../../domain/models/conversation.dart';
import '../../messaging/view/messages.dart';
import '../../messaging/view_models/messages_vm.dart';
import '../view_models/conversations_vm.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.conversationsViewModel});
  final ConversationsViewModel conversationsViewModel;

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

  Future<void> _createGroup(BuildContext context) async {
    final contacts = await conversationsViewModel.getContacts();
    if (!context.mounted) return;

    final selection = await showDialog<_GroupSelection>(
      context: context,
      builder: (_) => _GroupDialog(contacts: contacts, askName: true),
    );
    if (selection == null) return;
    await conversationsViewModel.createGroup(selection.name, selection.peerIds);
  }

  Future<void> _addToGroup(BuildContext context, Conversation group) async {
    final contacts = await conversationsViewModel.getContacts();
    if (!context.mounted) return;

    final selection = await showDialog<_GroupSelection>(
      context: context,
      builder: (_) => _GroupDialog(contacts: contacts, askName: false),
    );
    if (selection == null) return;
    await conversationsViewModel.inviteToGroup(group, selection.peerIds);
  }

  Widget? _buildTrailing(
    BuildContext context,
    Conversation conversation,
    int unread,
    AppLocalizations l10n,
  ) {
    final isGroup = conversation.type == ConversationType.group;
    if (unread == 0 && !isGroup) return null;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (unread > 0) Badge.count(count: unread),
        if (isGroup)
          IconButton(
            icon: const Icon(Icons.person_add),
            tooltip: l10n.addPeople,
            onPressed: () => _addToGroup(context, conversation),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _createGroup(context),
        tooltip: l10n.newGroupTooltip,
        child: const Icon(Icons.group_add),
      ),
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          Expanded(
            child: StreamBuilder<List<Conversation>>(
              stream: conversationsViewModel.watchConversations(),
              builder: (context, snapshot) {
                final conversations = snapshot.data ?? const <Conversation>[];
                return StreamBuilder<Map<String, int>>(
                  stream: conversationsViewModel.watchUnreadCounts(),
                  builder: (context, unreadSnapshot) {
                    final unreadCounts =
                        unreadSnapshot.data ?? const <String, int>{};
                    return ListView.builder(
                      padding: const EdgeInsets.only(right: 12),
                      itemCount: conversations.length,
                      itemBuilder: (context, index) {
                        final conversation = conversations[index];
                        final unread = unreadCounts[conversation.id] ?? 0;
                        return Dismissible(
                          key: Key(conversation.id),
                          onDismissed: (_) =>
                              conversationsViewModel.leave(conversation),
                          background: Container(color: Colors.red),
                          child: ListTile(
                            title: Text(
                              conversation.name ?? conversation.destinationId,
                            ),
                            trailing: _buildTrailing(
                              context,
                              conversation,
                              unread,
                              l10n,
                            ),
                            onTap: () =>
                                _openConversation(context, conversation),
                          ),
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

class _GroupSelection {
  const _GroupSelection(this.name, this.peerIds);
  final String name;
  final Set<String> peerIds;
}

class _GroupDialog extends StatefulWidget {
  const _GroupDialog({required this.contacts, required this.askName});
  final List<Contact> contacts;
  final bool askName;

  @override
  State<_GroupDialog> createState() => _GroupDialogState();
}

class _GroupDialogState extends State<_GroupDialog> {
  final _nameController = TextEditingController();
  final _selected = <String>{};

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      _selected.isNotEmpty &&
      (!widget.askName || _nameController.text.trim().isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.askName ? l10n.newGroupTooltip : l10n.addPeople),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.askName)
              TextField(
                controller: _nameController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: l10n.groupName,
                ),
              ),
            if (widget.contacts.isEmpty)
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(l10n.noContactsYet),
              ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final contact in widget.contacts)
                    CheckboxListTile(
                      title: Text(contact.displayName),
                      value: _selected.contains(contact.peerId),
                      onChanged: (checked) => setState(() {
                        if (checked == true) {
                          _selected.add(contact.peerId);
                        } else {
                          _selected.remove(contact.peerId);
                        }
                      }),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: _canSubmit
              ? () => Navigator.pop(
                  context,
                  _GroupSelection(_nameController.text.trim(), _selected),
                )
              : null,
          child: Text(widget.askName ? l10n.create : l10n.add),
        ),
      ],
    );
  }
}
