import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:antenna/ui/features/appel/view/appel.dart';
import 'package:antenna/ui/features/discovery/view_models/discovery_vm.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/ui/features/messaging/view/messages.dart';
import 'package:antenna/ui/features/messaging/view_models/messages_vm.dart';

class Discovery extends StatefulWidget {
  const Discovery({super.key, required this.discoveryViewModel});
  final DiscoveryViewModel discoveryViewModel;

  @override
  State<Discovery> createState() => _Discovery();
}

class _Discovery extends State<Discovery> {
  @override
  void initState() {
    super.initState();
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
                  onPressed: () {
                    Navigator.of(dialogContext).pop();

                    widget.discoveryViewModel.startCall(peerId: username);

                    Navigator.push(
                      pageContext,
                      MaterialPageRoute(
                        builder: (context) => CallPage(username: username),
                      ),
                    );
                  },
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
                Navigator.of(dialogContext).pop();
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
      appBar: AppBar(title: const Text('Discovery')),
      body: ListenableBuilder(
        listenable: widget.discoveryViewModel,
        builder: (context, _) {
          final users = widget.discoveryViewModel.users;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final username = users[index];

              return ListTile(
                title: Text(username),
                onTap: () {
                  _openPopup(context, username);
                },
              );
            },
          );
        },
      ),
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
}
