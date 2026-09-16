import 'package:flutter/material.dart';

import '../view_models/contacts_vm.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.contactsViewModel});
  final ContactsViewModel contactsViewModel;

  @override
  State<StatefulWidget> createState() => _Home();
}

class _Home extends State<Home> {
  List<String> contacts = [];

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    final result = await widget.contactsViewModel.getContacts();

    setState(() {
      contacts = result;
    });
  }

  void _openPopup(BuildContext context, String username) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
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
                  onPressed: () {},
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.builder(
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
    );
  }
}
