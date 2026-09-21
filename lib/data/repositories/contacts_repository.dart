import '../service/contacts_service.dart';

class ContactsRepository {
  final ContactsService _contactsService;

  ContactsRepository(this._contactsService);

  Future<List<String>> getContacts() {
    return _contactsService.getContacts();
  }
}
