import 'dart:async';

import '../rust/api/antenna_domain_command.dart';
import '../rust/api/antenna_domain_event.dart';
import '../rust/api/antenna_initiator.dart';

class NetworkService {
  NetworkService(this._initiator)
    : _events = _initiator.initialize().asBroadcastStream();

  final AntennaInitiator _initiator;
  final Stream<AntennaDomainEvent> _events;
  // Le service retient les abonnements de chaque classe
  // Comme ça une classe ne garde pas de champ subscription et appelle seulement off
  final Map<Object, List<StreamSubscription<Object>>> _subscriptionsByOwner =
      {};

  void on<T extends AntennaDomainEvent>(
    Object owner,
    void Function(T event) handler,
  ) {
    final subscription = _events
        .where((event) => event is T)
        .cast<T>()
        .listen(handler);
    (_subscriptionsByOwner[owner] ??= []).add(subscription);
  }

  String get localPeerId => _initiator.localPeerId();

  Future<void> send(AntennaDomainCommand command) async =>
      _initiator.sendCommand(command: command);

  void off(Object owner) {
    final subscriptions = _subscriptionsByOwner.remove(owner);
    if (subscriptions == null) return;
    for (final subscription in subscriptions) {
      subscription.cancel();
    }
  }
}
