import 'dart:async';

import '../../config/logging.dart';
import '../rust/api/antenna_domain_command.dart';
import '../rust/api/antenna_domain_event.dart';
import '../rust/api/antenna_engine.dart';

class NetworkService {
  NetworkService(
    this._engine,
    Stream<AntennaDomainEvent> events, {
    required this.localPeerId,
  }) {
    _events = StreamController.broadcast(
      onListen: () => _engineSubscription.resume(),
      onCancel: () => _engineSubscription.pause(),
    );
    _engineSubscription = events.listen(
      _events.add,
      onError: (Object error, StackTrace stackTrace) =>
          exitOnFatalError('Antenna engine stopped', error, stackTrace),
    )..pause();
  }

  /// The peer id of this device, fixed for the whole session.
  final String localPeerId;

  final AntennaEngineHandle _engine;
  late final StreamController<AntennaDomainEvent> _events;
  late final StreamSubscription<AntennaDomainEvent> _engineSubscription;

  void on<T extends AntennaDomainEvent>(void Function(T event) handler) {
    _events.stream.where((event) => event is T).cast<T>().listen(handler);
  }

  Future<void> send(AntennaDomainCommand command) =>
      _engine.sendCommand(command: command);

  void dispose() {
    _engineSubscription.cancel();
    _events.close();
    _engine.dispose();
  }
}
