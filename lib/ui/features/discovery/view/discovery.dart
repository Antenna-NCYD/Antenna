import 'package:flutter/material.dart';
import 'package:antenna/ui/features/appel/view/appel.dart';


class Discovery extends StatefulWidget {
  const Discovery({super.key});

  @override
  State<Discovery> createState() => _Discovery();
}

class _Discovery extends State<Discovery> {
  void _openPopup(BuildContext context, String username) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(child: Text(username)),
          content: const Text(
            'Choisissez une action pour cet interlocuteur.',
            textAlign: TextAlign.center,
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();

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
    const users = ['Daniel', 'Cédric', 'Youssef', 'Nico'];

    return Scaffold(
      appBar: AppBar(title: const Text('Discovery')),
      body: Center(
        child: Column(
          children: [
            // ElevatedButton(
            //   onPressed: () {
            //     Navigator.pop(context);
            //
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(
            //         builder: (context) => Home(),
            //       ),
            //     );
            //   },
            //   child: const Text('Menu'),
            // ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(8),
                children: [
                  for (final user in users)
                    ListTile(
                      title: Text(user),
                      onTap: () => _openPopup(context, user),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
