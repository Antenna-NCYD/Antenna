import 'dart:async';

import 'package:antenna/data/rust/api/antenna_domain_command.dart';
import 'package:antenna/data/rust/api/antenna_domain_event.dart';
import 'package:antenna/data/service/network_service.dart';
import 'package:antenna/domain/models/antenna_commands.g.dart';

class FakeNetworkService implements NetworkService {
  final StreamController<AntennaDomainEvent> _events =
      StreamController.broadcast();
  final List<AntennaDomainCommand> sentCommands = [];
  Object? sendError;

  @override
  void on<T extends AntennaDomainEvent>(void Function(T event) handler) {
    _events.stream.where((event) => event is T).cast<T>().listen(handler);
  }

  @override
  Future<void> send(AntennaDomainCommand command) async {
    sentCommands.add(command);
    final error = sendError;
    if (error != null) throw error;
  }

  @override
  void dispose() {}

  void emit(AntennaDomainEvent event) => _events.add(event);

  int get privateMessagesSent =>
      sentCommands.whereType<SendPrivateMessageCommand>().length;

  List<EndCallCommand> get endedCalls =>
      sentCommands.whereType<EndCallCommand>().toList();
}
