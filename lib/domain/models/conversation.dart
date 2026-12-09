enum ConversationType { private, group }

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
    this.name,
    this.lastMessageAt,
  });

  final String id;
  final ConversationType type;
  final String destinationId;
  final String? name;
  final DateTime? lastMessageAt;

  bool get isGroup => type == ConversationType.group;
  bool get isPrivate => type == ConversationType.private;

  String get displayName => name ?? destinationId;

  MessageDestination get destination => switch (type) {
    ConversationType.private => PrivateDestination(peerId: destinationId),
    ConversationType.group => GroupDestination(topicId: destinationId),
  };
}
