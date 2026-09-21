import 'package:antenna/data/repositories/contacts_repository.dart';

class ContactsViewModel {
  final ContactsRepository _contactsRepository;

  ContactsViewModel(this._contactsRepository);

  Future<List<String>> getContacts() async {
    final result = await _contactsRepository.getContacts();
    return result;
  }
}
