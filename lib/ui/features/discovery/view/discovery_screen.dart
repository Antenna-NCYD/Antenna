import 'package:antenna/data/rust/api/model/peer_connection_status.dart';
import 'package:flutter/material.dart';

import '../../../../data/model/discovered_peer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../view_models/discovery_view_model.dart';
import 'peer_tile.dart';

class DiscoveryScreen extends StatelessWidget {
  const DiscoveryScreen({super.key, required this.viewModel});

  final DiscoveryViewModel viewModel;

  Future<void> _addContact(BuildContext context, DiscoveredPeer peer) async {
    final l10n = AppLocalizations.of(context);

    await viewModel.addContact(
      peerId: peer.peerId,
      name: peer.label,
      connectionStatus: peer.connectionStatus ?? PeerConnectionStatus.offline,
    );
    if (!context.mounted) return;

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
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.medium,
              vertical: AppSpacing.compact,
            ),
            child: Align(
              child: SizedBox(
                width:
                    MediaQuery.sizeOf(context).width *
                    AppLayout.searchBarWidthFactor,
                child: SearchBar(
                  hintText: l10n.searchPeopleHint,
                  leading: const Icon(Icons.search),
                  padding: const WidgetStatePropertyAll<EdgeInsets>(
                    EdgeInsets.symmetric(horizontal: AppSpacing.medium),
                  ),
                  onChanged: viewModel.search,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: viewModel,
              builder: (context, _) {
                final peers = viewModel.peers;

                if (peers.isEmpty) {
                  return Center(child: Text(l10n.noPeopleFoundMessage));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.small),
                  itemCount: peers.length,
                  itemBuilder: (context, index) {
                    final peer = peers[index];

                    return PeerTile(
                      peer: peer,
                      onAddContact: () => _addContact(context, peer),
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
