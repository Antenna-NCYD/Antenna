import '../../../../data/repositories/meeting_repository.dart';
import '../../../../data/service/webrtc_service.dart';

class MeetingViewModel {
  final MeetingRepository _meetingRepository;

  MeetingViewModel(this._meetingRepository);

  Stream<CallState> get callState => _meetingRepository.callState;

  Future<void> startCall(String peerId) async =>
      await _meetingRepository.startCall(peerId);
  Future<void> acceptCall() async => await _meetingRepository.acceptCall();
  Future<void> endCall() async => await _meetingRepository.endCall();
}
