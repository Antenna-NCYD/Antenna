import 'dart:async';

import 'package:logging/logging.dart';

import '../rust/api/antenna_domain_command.dart';
import '../rust/api/antenna_domain_event.dart';
import '../rust/api/antenna_initiator.dart';

class NetworkService {
  NetworkService(this._initiator);

  final AntennaInitiator _initiator;
  final Logger _logger = Logger('antenna.network');
  final StreamController<AntennaDomainEvent> _events =
      StreamController.broadcast();
  StreamSubscription<AntennaDomainEvent>? _engineSubscription;
  // Le service retient les abonnements de chaque classe
  // Comme ça une classe ne garde pas de champ subscription et appelle seulement off
  final Map<Object, List<StreamSubscription<Object>>> _subscriptionsByOwner =
      {};

  void start(String peerId) {
    _logger.info('Starting network');
    _engineSubscription ??= _initiator
        .initialize(peerId: peerId)
        .listen(_events.add, onError: _events.addError);
  }

  void on<T extends AntennaDomainEvent>(
    Object owner,
    void Function(T event) handler,
  ) {
    final subscription = _events.stream
        .where((event) => event is T)
        .cast<T>()
        .listen(handler);
    (_subscriptionsByOwner[owner] ??= []).add(subscription);
  }

  Future<bool> checkStartup(String peerId) {
    return _initiator.checkStartup(peerId: peerId);
  }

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
