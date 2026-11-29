import 'package:antenna/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:antenna/data/model/discovered_peer.dart';
import 'package:antenna/ui/features/discovery/view_models/discovery_vm.dart';
import 'package:similarity/similarity.dart';

class Discovery extends StatefulWidget {
  const Discovery({super.key, required this.discoveryViewModel});
  final DiscoveryViewModel discoveryViewModel;

  @override
  State<Discovery> createState() => _Discovery();
}

class _Discovery extends State<Discovery> {
  String _searchQuery = '';

  bool matchesSearch(String name, String query) {
    if (query.isEmpty) return true;

    name = name.toLowerCase().trim();
    query = query.toLowerCase().trim();

    if (name.contains(query)) return true;

    final words = name.split(RegExp(r'\s+'));

    for (final word in words) {
      final distance = dLStringDistance(word, query);
      final maxErrors = query.length >= 6 ? 2 : 1;
      if (distance <= maxErrors) return true;
    }

    return false;
  }

  Future<void> _addContact(DiscoveredPeer peer) async {
    final l10n = AppLocalizations.of(context);
    await widget.discoveryViewModel.addContact(
      peerId: peer.peerId,
      name: peer.label,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.contactAddedMessage(peer.label))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.discoveryPageTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Align(
              alignment: Alignment.center,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: SearchBar(
                  hintText: l10n.searchPeopleHint,
                  leading: const Icon(Icons.search),
                  padding: const WidgetStatePropertyAll<EdgeInsets>(
                    EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onChanged: (value) => setState(() => _searchQuery = value),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: widget.discoveryViewModel,
              builder: (context, _) {
                final peers = widget.discoveryViewModel.peers
                    .where((peer) => matchesSearch(peer.label, _searchQuery))
                    .toList();

                if (peers.isEmpty) {
                  return Center(child: Text(l10n.noPeopleFoundMessage));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: peers.length,
                  itemBuilder: (context, index) {
                    final peer = peers[index];
                    return ListTile(
                      title: Text(peer.label),
                      trailing: IconButton(
                        onPressed: () => _addContact(peer),
                        icon: const Icon(Icons.person_add, size: 20),
                        tooltip: l10n.addContactTooltip,
                      ),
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
