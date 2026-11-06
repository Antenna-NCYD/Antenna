import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/domain/models/contact.dart';
import 'package:antenna/domain/models/group_chat.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../data/service/group_service.dart';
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
  List<Contact> contacts = [];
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
    showDialog(
      context: pageContext,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          title: Center(child: Text(username)),
          content: const Text(
            'This is the content inside your pop-up window.',
            textAlign: TextAlign.center,
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.call),
                  tooltip: 'Call',
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add_ic_call_rounded),
                  tooltip: 'Add contact',
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    _openMessages(pageContext, username);
                  },
                  icon: const Icon(Icons.message_rounded),
                  tooltip: 'Message',
                ),
              ],
            ),

            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _openMessages(BuildContext pageContext, String username) {
    final messagesRepository = pageContext.read<MessagesRepository>();
    final conversation = Conversation(id: "", destination: DirectDestination(peerId: ""), name: username);
    Navigator.push(
      pageContext,
      MaterialPageRoute(
        builder: (context) => MessagesScreen(
          viewModel: MessagesViewModel(
            messagesRepository: messagesRepository,
            currentUserId: 'current-user',
            conversation: conversation,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Contacts', style: TextStyle(fontSize: 18)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final username = contacts[index].displayName;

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
            child: Text('Groups', style: TextStyle(fontSize: 18)),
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
}
