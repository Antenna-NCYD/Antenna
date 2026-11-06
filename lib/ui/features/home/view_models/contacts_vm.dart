import 'package:antenna/data/repositories/contacts_repository.dart';
import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/data/service/group_service.dart';
import 'package:antenna/domain/models/group_chat.dart';
import 'package:flutter/cupertino.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../../../domain/models/contact.dart';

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

  Future<List<Contact>> getContacts() async {
    await _contactsRepository.fetchContacts();
    return await _contactsRepository.getContacts();
  }

  Future<List<GroupChat>> getGroups() async {
    await _groupRepository.fetchGroups();
    final result = await _groupRepository.getGroups();
    return result;
  }

  Future<void> leaveGroup(MessageDestination destination) async {
    if (destination is GroupDestination) {
      await _groupRepository.quitGroupChat(destination.chatId);
    }
  }

  Future<List<Conversation>> getConversations() async {
    List<GroupChat> groups = await getGroups();
    List<Contact> contacts = await getContacts();
    List<Conversation> conversations = [];

    groups.forEach(
      (group) => conversations.add(
        new Conversation(
            id: Uuid().v4(config: V4Options(null, CryptoRNG()),),
            destination: new GroupDestination(chatId: group.chatId),
            name: group.name
        )
      )
    );

    contacts.forEach(
      (contact) => conversations.add(
        new Conversation(
          id: Uuid().v4(config: V4Options(null, CryptoRNG()),),
          destination: new DirectDestination(peerId: contact.peerId),
          name: contact.displayName
        )
      )
    );

    return conversations;
  }
}
