import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Discovery extends StatefulWidget {
  const Discovery({super.key});

  //@override
  //State<Discovery> createSate() => _Discovery();
  @override
  State<StatefulWidget> createState() => _Discovery();
}

class _Discovery extends State<Discovery>{
  void _openPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Center(
            child: Text('Username'),
          ),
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
      appBar: AppBar(
        title: const Text('Discovery'),
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(8),
                children: <Widget>[
                  ListTile(
                      title: const Text('Daniel'),
                      onTap: () {
                        _openPopup(context);
                      },
                  ),
                  ListTile(
                    title: const Text('Cédric'),
                    onTap: () {
                      _openPopup(context);
                    },
                  ),
                  ListTile(
                    title: const Text('Youssef'),
                    onTap: () {
                      _openPopup(context);
                    },
                  ),
                  ListTile(
                    title: const Text('Nico'),
                    onTap: () {
                      _openPopup(context);
                    },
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

