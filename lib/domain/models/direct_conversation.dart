/// Construit l'identifiant d'une conversation directe entre 2 peers.
///
/// Le tri garantit le même résultat, quel que soit l'ordre des participants.
String directConversationId(String firstPeerId, String secondPeerId) {
  if (firstPeerId.isEmpty || secondPeerId.isEmpty) {
    throw ArgumentError('Both peer IDs are required');
  }

  final participants = [firstPeerId, secondPeerId]..sort();

  return 'direct:${participants[0]}:${participants[1]}';
}
