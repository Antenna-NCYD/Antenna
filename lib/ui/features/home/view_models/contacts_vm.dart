import 'package:antenna/data/repositories/contacts_repository.dart';
import 'package:antenna/data/repositories/conversation_repository.dart';
import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/data/service/group_service.dart';
import 'package:antenna/domain/models/group_chat.dart';
import 'package:flutter/cupertino.dart';
import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/uuid.dart';

import '../../../../domain/models/contact.dart';
import '../../../../domain/models/conversation.dart';

class ContactsViewModel extends ChangeNotifier {
  final ContactsRepository _contactsRepository;
  final ConversationRepository _conversationRepository;

  ContactsViewModel(this._contactsRepository, this._conversationRepository);

  Future<List<Contact>> getContacts() async {
    await _contactsRepository.fetchContacts();
    return await _contactsRepository.getContacts();
  }

  Future<List<Conversation>> getConversations() async {
    return await _conversationRepository.getAll();
    /*await _groupRepository.fetchGroups();
    final result = await _groupRepository.getGroups();
    return result;*/
  }

  Future<void> leaveGroup(MessageDestination destination) async {
    if (destination is GroupDestination) {
      await _conversationRepository.quitGroup(destination.topicId);
    }
  }

}
