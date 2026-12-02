import '../../../../data/repositories/contacts_repository.dart';
import '../../../../data/repositories/conversation_repository.dart';
import '../../../../domain/models/contact.dart';
import '../../../../domain/models/conversation.dart';

class ConversationsViewModel {
  ConversationsViewModel(
    this._conversationRepository,
    this._contactsRepository,
  );
  final ConversationRepository _conversationRepository;
  final ContactsRepository _contactsRepository;

  late final Stream<List<Conversation>> _conversations = _conversationRepository
      .watchAll();
  Stream<List<Conversation>> watchConversations() => _conversations;

  Future<List<Contact>> getContacts() async {
    await _contactsRepository.fetchContacts();
    return _contactsRepository.getContacts();
  }

  Future<void> createGroup(String name, Set<String> peerIds) =>
      _conversationRepository.createGroup(name, peerIds);

  Future<void> inviteToGroup(Conversation group, Set<String> peerIds) =>
      _conversationRepository.inviteToGroup(
        peerIds,
        group.id,
        group.name ?? '',
      );

  Future<void> leave(Conversation conversation) =>
      _conversationRepository.quitGroup(conversation);

  late final Stream<Map<String, int>> _unreadCounts = _conversationRepository
      .watchUnreadCounts();
  Stream<Map<String, int>> watchUnreadCounts() => _unreadCounts;
}
