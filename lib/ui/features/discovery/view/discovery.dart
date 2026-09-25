import 'package:flutter/material.dart';
import 'package:antenna/ui/features/appel/view/appel.dart';
import 'package:antenna/ui/features/discovery/view_models/discovery_vm.dart';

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
                  onPressed: () {
                    Navigator.of(context).pop();

                    widget.discoveryViewModel.startCall(peerId: username);

                    Navigator.push(
                      context,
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
}
