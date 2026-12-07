import 'dart:async';

import 'package:antenna/data/rust/api/model/peer_connection_status.dart';
import 'package:antenna/data/service/database/app_database.dart';
import 'package:drift/drift.dart';

import '../../domain/models/antenna_events.g.dart';
import '../../domain/models/contact.dart';
import '../mappers/contact_mapper.dart';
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

  late List<Contact> _contacts = [];
  // Note : One day, we may not only have PeerConnectionStatus.
  late Map<String, PeerConnectionStatus> _currentStatuses = {};
  final StreamController<(String, PeerConnectionStatus)>
  _contactsConnectionStatusesController =
      StreamController<(String, PeerConnectionStatus)>.broadcast();

  Stream<(String, PeerConnectionStatus)> get contactsConnectionStatuses =>
      _contactsConnectionStatusesController.stream;

  // Return the last known connection status of a contact, if any
  PeerConnectionStatus? getConnectionStatus(String peerId) =>
      _currentStatuses[peerId];

  // Return loaded contacts
  Future<List<Contact>> getContacts() async {
    return _contacts;
  }

  // Load contacts from the database
  Future<void> fetchContacts() async {
    final rows = await _db.managers.contacts.get();

    _contacts = rows.map((row) => row.toDomain()).toList();
    _currentStatuses = Map.fromEntries(
      _contacts.asMap().entries.map(
        (map) => MapEntry(
          map.value.peerId,
          _currentStatuses[map.value.peerId] ?? PeerConnectionStatus.offline,
        ),
      ),
    );
  }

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

  void _handleConnectionStatusChange(PeerConnectionStatusChangedEvent event) {
    _currentStatuses[event.peerId] = event.status;
    _contactsConnectionStatusesController.add((event.peerId, event.status));
  }
}
