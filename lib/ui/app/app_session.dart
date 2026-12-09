import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/contacts_repository.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../data/repositories/meeting_repository.dart';
import '../../data/service/webrtc_service.dart';
import '../features/meeting/view/meeting_screen.dart';
import '../features/meeting/view_models/meeting_view_model.dart';
import 'app_shell.dart';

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

  Future<void> _onCallState(CallState state) async {
    final peerId = _webRTCService.remotePeerId;
    if (state != CallState.ringing || peerId == null) return;

    final navigator = Navigator.of(context);
    final meetingRepository = context.read<MeetingRepository>();
    final callerName = await context.read<ContactsRepository>().findDisplayName(
      peerId,
    );

    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => MeetingScreen(
          viewModel: MeetingViewModel(meetingRepository),
          username: callerName ?? peerId,
          peerId: peerId,
          isIncoming: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => const AppShell();
}
