import 'package:antenna/data/service/database/app_database.dart';
import 'package:drift/drift.dart';

import '../../domain/models/contact.dart';
import '../mappers/contact_mapper.dart';

class ContactsRepository {
  ContactsRepository(this._db);

  final AppDatabase _db;
  late List<Contact> _contacts = [];

  // Return loaded contacts
  Future<List<Contact>> getContacts() async {
    return _contacts;
  }

  // Load contacts from the database
  Future<void> fetchContacts() async {
    final rows = await _db.managers.contacts.get();

    _contacts = rows.map((row) => row.toDomain()).toList();
  }

  Future<void> addToContacts(String peerId, String name) async {
    await _db.managers.contacts.create(
      (contact) => contact(displayName: name, peerId: peerId),
      mode: InsertMode.insertOrReplace,
    );
  }
}
