import '../../data/service/group_service.dart';

sealed class MessageDestination {
  const MessageDestination();
}

class GroupDestination extends MessageDestination {
  const GroupDestination({required this.topicId});
  final String topicId;
}

class PrivateDestination extends MessageDestination {
  const PrivateDestination({required this.peerId});
  final String peerId;
}

class Conversation {
  const Conversation({
    required this.id,
    required this.type,
    required this.destinationId,
    this.title,
    this.lastMessageAt,
  });

  final String id;
  final ConversationType type;
  final String destinationId;
  final String? title;
  final DateTime? lastMessageAt;

  MessageDestination get destination => switch (type) {
    ConversationType.private => PrivateDestination(peerId: destinationId),
    ConversationType.group => GroupDestination(topicId: destinationId),
  };
}