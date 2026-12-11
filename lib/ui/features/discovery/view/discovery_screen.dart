import 'package:flutter/material.dart';

import '../../../../data/model/discovered_peer.dart';
import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/page_body.dart';
import '../../../../utils/widgets/soft_input_decoration.dart';
import '../view_models/discovery_view_model.dart';
import 'peer_tile.dart';

class DiscoveryScreen extends StatelessWidget {
  const DiscoveryScreen({super.key, required this.viewModel});

  final DiscoveryViewModel viewModel;

  Future<void> _addContact(BuildContext context, DiscoveredPeer peer) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.contactAddedMessage(peer.label);

    await viewModel.addContact(peer);
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.discoveryPageTitle)),
      body: PageBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.medium,
                vertical: AppSpacing.compact,
              ),
              child: TextField(
                onChanged: viewModel.search,
                decoration: softInputDecoration(
                  context,
                  hint: l10n.searchPeopleHint,
                  icon: Icons.search,
                ),
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: viewModel,
                builder: (context, _) {
                  final peers = viewModel.peers;

                  if (peers.isEmpty) {
                    return EmptyState(
                      icon: Icons.explore_outlined,
                      title: l10n.noPeopleFoundMessage,
                      hint: l10n.noPeopleFoundHint,
                    );
                  }

                  return StreamBuilder<Set<String>>(
                    stream: viewModel.contactIds,
                    builder: (context, snapshot) {
                      final contactIds = snapshot.data ?? const <String>{};

                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: peers.length,
                        itemBuilder: (context, index) {
                          final peer = peers[index];

                          return PeerTile(
                            peer: peer,
                            isContact: contactIds.contains(peer.peerId),
                            onAddContact: () => _addContact(context, peer),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
