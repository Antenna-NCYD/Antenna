import 'package:antenna/data/repositories/contacts_repository.dart';
import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/domain/models/group_chat.dart';
import 'package:flutter/cupertino.dart';

class ContactsViewModel extends ChangeNotifier {
  final ContactsRepository _contactsRepository;
  final GroupRepository _groupRepository;

  ContactsViewModel(this._contactsRepository, this._groupRepository) {
    _groupRepository.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _groupRepository.removeListener(notifyListeners);
    super.dispose();
  }

  Future<List<String>> getContacts() async {
    final result = await _contactsRepository.getContacts();
    return result;
  }

  Future<List<GroupChat>> getGroups() async {
    await _groupRepository.fetchGroups();
    final result = await _groupRepository.getGroups();
    return result;
  }

  Future<void> leaveGroup(String chatID) async {
    await _groupRepository.quitGroupChat(chatID);
  }

  Future<void> publishMessage(String chatID) async {
    return _groupRepository.publishMessage(chatID, "Salut mon pote!");
  }
}
