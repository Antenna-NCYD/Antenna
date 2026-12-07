import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/conversation_repository.dart';
import '../../data/repositories/meeting_repository.dart';
import '../../data/service/webrtc_service.dart';
import '../features/meeting/view/meeting_screen.dart';
import '../features/meeting/view_models/meeting_view_model.dart';
import 'nav_bar.dart';

class AppSession extends StatefulWidget {
  const AppSession({super.key});

  @override
  State<AppSession> createState() => _AppSessionState();
}

class _AppSessionState extends State<AppSession> {
  late final WebRTCService _webRTCService;
  late final StreamSubscription<CallState> _callSubscription;

  @override
  void initState() {
    super.initState();
    _webRTCService = context.read<WebRTCService>();
    context.read<ConversationRepository>().subscribeToGroups();

    _callSubscription = _webRTCService.callState.listen(_onCallState);
  }

  @override
  void dispose() {
    _callSubscription.cancel();
    super.dispose();
  }

  void _onCallState(CallState state) {
    if (state != CallState.ringing || !mounted) return;

    final peerId = _webRTCService.remotePeerId;
    if (peerId == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MeetingScreen(
          viewModel: MeetingViewModel(context.read<MeetingRepository>()),
          username: peerId, // FIXME: En attendant
          peerId: peerId,
          isIncoming: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => const NavBar();
}
