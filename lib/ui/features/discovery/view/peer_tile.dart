import 'package:flutter/material.dart';

import '../../../../data/model/discovered_peer.dart';
import '../../../../utils/connection_status.dart';
import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/single_line_text.dart';
import '../../../core/widgets/avatar_status_indicator.dart';

class PeerTile extends StatelessWidget {
  const PeerTile({
    super.key,
    required this.peer,
    required this.isContact,
    required this.onAddContact,
  });

  static const double actionWidth = 88;
  static const double actionHeight = 32;
  static final ButtonStyle _actionStyle = FilledButton.styleFrom(
    minimumSize: const Size(actionWidth, actionHeight),
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.compact),
    shape: const StadiumBorder(),
  );

  final DiscoveredPeer peer;
  final bool isContact;
  final VoidCallback onAddContact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListTile(
      leading: AvatarStatusIndicator(
        name: peer.label,
        id: peer.peerId,
        statusColor: peer.connectionStatus.color,
      ),
      title: SingleLineText(peer.label),
      subtitle: Text(peer.connectionStatus.label(l10n)),
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.medium),
      trailing: isContact
          ? FilledButton.tonalIcon(
              onPressed: null,
              style: _actionStyle,
              icon: const Icon(Icons.check, size: AppSizes.iconSmall),
              label: Text(l10n.contactAddedLabel),
            )
          : FilledButton(
              onPressed: onAddContact,
              style: _actionStyle,
              child: Text(l10n.addContactAction),
            ),
    );
  }
}
