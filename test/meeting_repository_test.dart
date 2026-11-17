import 'package:antenna/data/repositories/meeting_repository.dart';
import 'package:antenna/data/rust/api/antenna_domain_event.dart';
import 'package:antenna/data/service/webrtc_service.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_network_service.dart';

const firstCaller = 'first-caller';
const secondCaller = 'second-caller';
const offerSdp = 'offer-sdp';

AntennaDomainEvent offerFrom(String peerId) =>
    AntennaDomainEvent.receivedCallOffer(peerId: peerId, sdp: offerSdp);

void main() {
  late FakeNetworkService network;
  late WebRTCService webRTC;

  void startMeetingRepository() {
    network = FakeNetworkService();
    webRTC = WebRTCService();
    MeetingRepository(network, webRTC);
  }

  testWidgets('an offer received during a call does not replace it', (
    tester,
  ) async {
    startMeetingRepository();
    final states = <CallState>[];
    webRTC.callState.listen(states.add);

    network.emit(offerFrom(firstCaller));
    network.emit(offerFrom(secondCaller));
    await tester.pump();

    expect(webRTC.remotePeerId, firstCaller);
    expect(states, [CallState.ringing]);
    await tester.pump(MeetingRepository.unansweredCallTimeout);
  });

  testWidgets('an unanswered incoming call is ended after the timeout', (
    tester,
  ) async {
    startMeetingRepository();
    network.emit(offerFrom(firstCaller));
    await tester.pump();
    expect(network.endedCalls, isEmpty);

    await tester.pump(MeetingRepository.unansweredCallTimeout);

    expect(network.endedCalls.single.peerId, firstCaller);
  });

  testWidgets('a call ended by the caller is not ended again later', (
    tester,
  ) async {
    startMeetingRepository();
    network.emit(offerFrom(firstCaller));
    network.emit(AntennaDomainEvent.callEnded(peerId: firstCaller));
    await tester.pump();

    await tester.pump(MeetingRepository.unansweredCallTimeout);

    expect(network.endedCalls, isEmpty);
  });
}
