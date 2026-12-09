import 'dart:async';

import 'package:drift/drift.dart';

import '../../domain/models/antenna_events.g.dart';
import '../../domain/models/contact.dart';
import '../mappers/contact_mapper.dart';
import '../rust/api/model/peer_connection_status.dart';
import '../service/database/app_database.dart';
import '../service/network_service.dart';

class ContactsRepository {
  ContactsRepository(this._db, this._networkService) {
    _networkService.on(_handleConnectionStatusChange);
  }

  void dispose() {
    _contactsConnectionStatusesController.close();
  }

  final AppDatabase _db;
  final NetworkService _networkService;

  // Note : One day, we may not only have PeerConnectionStatus.
  final Map<String, PeerConnectionStatus> _currentStatuses = {};
  final StreamController<(String, PeerConnectionStatus)>
  _contactsConnectionStatusesController =
      StreamController<(String, PeerConnectionStatus)>.broadcast();

  Stream<(String, PeerConnectionStatus)> get contactsConnectionStatuses =>
      _contactsConnectionStatusesController.stream;

  /// The last known connection status of a contact.
  PeerConnectionStatus getConnectionStatus(String peerId) =>
      _currentStatuses[peerId] ?? PeerConnectionStatus.offline;

  Future<List<Contact>> getContacts() async {
    final rows = await _db.managers.contacts.get();
    return rows.map((row) => row.toDomain()).toList();
  }

  Future<String?> findDisplayName(String peerId) async {
    final contact = await _db.managers.contacts
        .filter((c) => c.peerId.equals(peerId))
        .getSingleOrNull();
    return contact?.displayName;
  }

  Stream<Map<String, String>> watchDisplayNames() => _db.managers.contacts
      .watch()
      .map((rows) => {for (final row in rows) row.peerId: row.displayName});

  Future<void> addToContacts(
    String peerId,
    String name,
    PeerConnectionStatus connectionStatus,
  ) async {
    await _db.managers.contacts.create(
      (contact) => contact(displayName: name, peerId: peerId),
      mode: InsertMode.insertOrReplace,
    );

    _currentStatuses[peerId] = connectionStatus;
  }

  Future<void> removeContact(String peerId) async {
    await _db.managers.contacts.filter((c) => c.peerId.equals(peerId)).delete();
    _currentStatuses.remove(peerId);
  }

  void _handleConnectionStatusChange(PeerConnectionStatusChangedEvent event) {
    _currentStatuses[event.peerId] = event.status;
    _contactsConnectionStatusesController.add((event.peerId, event.status));
  }
}
