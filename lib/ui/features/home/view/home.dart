import 'package:antenna/domain/models/group_chat.dart';
import 'package:antenna/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import '../view_models/contacts_vm.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/ui/features/messaging/view/messages.dart';
import 'package:antenna/ui/features/messaging/view_models/messages_vm.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.contactsViewModel});
  final ContactsViewModel contactsViewModel;

  @override
  State<StatefulWidget> createState() => _Home();
}

class _Home extends State<Home> {
  List<String> contacts = [];
  List<GroupChat> groups = [];

  @override
  void initState() {
    super.initState();
    _loadUsers();
    _loadGroups();
  }

  Future<void> _loadUsers() async {
    final result = await widget.contactsViewModel.getContacts();

    setState(() {
      contacts = result;
    });
  }

  Future<void> _loadGroups() async {
    final result = await widget.contactsViewModel.getGroups();

    setState(() {
      groups = result;
    });
  }

  void _openPopup(BuildContext pageContext, String username) {
    final l10n = AppLocalizations.of(pageContext)!;

    showDialog(
      context: pageContext,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          title: Center(child: Text(username)),
          content: Text(l10n.contactPopupContent, textAlign: TextAlign.center),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.call),
                  tooltip: l10n.callTooltip,
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add_ic_call_rounded),
                  tooltip: l10n.addContactTooltip,
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    _openMessages(pageContext, username);
                  },
                  icon: const Icon(Icons.message_rounded),
                  tooltip: l10n.messageTooltip,
                ),
              ],
            ),

            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(l10n.closeButtonLabel),
            ),
          ],
        );
      },
    );
  }

  void _openMessages(BuildContext pageContext, String username) {
    final messagesRepository = pageContext.read<MessagesRepository>();

    Navigator.push(
      pageContext,
      MaterialPageRoute(
        builder: (context) => MessagesScreen(
          viewModel: MessagesViewModel(
            messagesRepository: messagesRepository,
            conversationId: 'current-user-$username',
            currentUserId: 'current-user',
            receiverId: username,
            contactName: username,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.contactsPageTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              l10n.contactsSectionTitle,
              style: TextStyle(fontSize: 18),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final username = contacts[index];

                return ListTile(
                  title: Text(username),
                  onTap: () {
                    _openPopup(context, username);
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              l10n.groupsSectionTitle,
              style: TextStyle(fontSize: 18),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: groups.length,
              itemBuilder: (context, index) {
                final group = groups[index];

                return Dismissible(
                  key: Key(group.chatId),
                  onDismissed: (direction) {
                    setState(() {
                      widget.contactsViewModel.leaveGroup(group.chatId);
                      groups.removeAt(index);
                    });
                  },
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  child: ListTile(
                    title: Text(group.name),
                    onTap: () {
                      publishMessage(context, group.chatId);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> publishMessage(BuildContext pageContext, String chatID) =>
      widget.contactsViewModel.publishMessage(chatID);
}
