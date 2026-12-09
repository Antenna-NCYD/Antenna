import 'package:flutter/material.dart';

import '../data/rust/api/model/peer_connection_status.dart';
import '../l10n/app_localizations.dart';

extension ConnectionStatusColor on PeerConnectionStatus? {
  Color get color => switch (this) {
    PeerConnectionStatus.direct => Colors.green,
    PeerConnectionStatus.relayed => Colors.blue,
    PeerConnectionStatus.disconnected => Colors.amber,
    PeerConnectionStatus.offline || null => Colors.grey,
  };
}

extension ConnectionStatusLabel on PeerConnectionStatus {
  String label(AppLocalizations l10n) => switch (this) {
    PeerConnectionStatus.direct => l10n.statusConnected,
    PeerConnectionStatus.relayed => l10n.statusRelayed,
    PeerConnectionStatus.disconnected => l10n.statusDisconnected,
    PeerConnectionStatus.offline => l10n.statusOffline,
  };
}
