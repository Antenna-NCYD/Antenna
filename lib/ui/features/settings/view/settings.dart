import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _Settings();
}

class _Settings extends State<Settings> {
  // TODO: temporary values that will be replaced when the page is connected to the true profile.
  static const String _peerId = '12D3KooWQ8fZ88888fQz';

  bool localDiscovery = true;
  bool externalDiscovery = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SectionCard(
                title: 'Profile',
                children: [
                  ListTile(
                    leading: const CircleAvatar(child: Text('DA')),
                    title: const Text('Username'),
                    subtitle: const Text('Daniel'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.badge_outlined),
                    title: const Text('Identifier (peer_id)'),
                    subtitle: const Text(_peerId),
                    trailing: IconButton(
                      icon: const Icon(Icons.copy),
                      tooltip: 'Copy',
                      onPressed: () {
                        Clipboard.setData(const ClipboardData(text: _peerId));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Peer ID copied')),
                        );
                      },
                    ),
                  ),
                ],
              ),
              _SectionCard(
                title: 'Discovery',
                children: [
                  SwitchListTile(
                    secondary: const Icon(Icons.wifi_tethering),
                    title: const Text('Local discovery'),
                    subtitle: const Text('Find devices on the same network'),
                    value: localDiscovery,
                    onChanged: (value) =>
                        setState(() => localDiscovery = value),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.public),
                    title: const Text('External discovery'),
                    subtitle: const Text('Find peers over the Internet'),
                    value: externalDiscovery,
                    onChanged: (value) =>
                        setState(() => externalDiscovery = value),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            clipBehavior: Clip.antiAlias,
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
