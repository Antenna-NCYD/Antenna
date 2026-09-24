import '../../domain/models/antenna_commands.g.dart';
import '../service/network_service.dart';

class MeetingRepository {
  MeetingRepository(this._networkService);

  final NetworkService _networkService;

  Future<void> startCall({required String peerId}) =>
      _networkService.send(StartCallCommand(peerId: peerId, address: ''));
}
