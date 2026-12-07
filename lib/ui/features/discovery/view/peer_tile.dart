import 'package:antenna/utils/connection_status.dart';
import 'package:flutter/material.dart';

import '../../../../data/model/discovered_peer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_sizes.dart';

class PeerTile extends StatelessWidget {
  const PeerTile({super.key, required this.peer, required this.onAddContact});

  final DiscoveredPeer peer;
  final VoidCallback onAddContact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListTile(
      // Discovery indicator
      leading: Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ConnectionStatusUtil.getFrom(peer.connectionStatus),
        ),
      ),

      title: Text(peer.label),
      trailing: IconButton(
        onPressed: onAddContact,
        icon: const Icon(Icons.person_add, size: AppSizes.iconMedium),
        tooltip: l10n.addContactTooltip,
      ),
    );
  }
}
