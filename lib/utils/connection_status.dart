import 'package:antenna/data/rust/api/model/peer_connection_status.dart';
import 'package:flutter/material.dart';

class ConnectionStatusUtil {
  static Color getFrom(PeerConnectionStatus? connectionStatus) =>
      switch (connectionStatus) {
        PeerConnectionStatus.direct => Colors.green,
        PeerConnectionStatus.relayed => Colors.blue,
        PeerConnectionStatus.disconnected => Colors.amber,
        PeerConnectionStatus.offline => Colors.grey,
        null => Colors.grey,
      };
}
