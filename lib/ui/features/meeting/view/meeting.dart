import 'package:antenna/data/service/webrtc_service.dart';
import 'package:antenna/l10n/app_localizations.dart';
import 'package:antenna/ui/features/meeting/view_model/meeting_vm.dart';
import 'package:flutter/material.dart';

class Meeting extends StatefulWidget {
  const Meeting({
    super.key,
    required this._meetingViewModel,
    required this.username,
    required this.peerId,
    this.isIncoming = false,
  });

  final MeetingViewModel _meetingViewModel;

  final String username;
  final String peerId;
  final bool isIncoming;

  @override
  State<Meeting> createState() => _MeetingState();
}

class _MeetingState extends State<Meeting> {
  // Sometimes, the callstate can fluctuate between ending and another state.
  // Which can pop the page more than once (and creates a black screen).
  // _isEndingCall is to make sure that the Navigator pops the page only once.
  bool _isEndingCall = false;

  @override
  void initState() {
    super.initState();
    if (!widget.isIncoming) {
      widget._meetingViewModel.startCall(widget.peerId);
    }
  }

  @override
  void dispose() {
    super.dispose();
    widget._meetingViewModel.endCall();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<CallState>(
      stream: widget._meetingViewModel.callState,
      builder: (context, snapshot) {
        final state =
            snapshot.data ??
            (widget.isIncoming ? CallState.ringing : CallState.calling);

        if (state == CallState.ended && !_isEndingCall) {
          _isEndingCall = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Navigator.of(context).pop();
            }
          });
        }

        return Scaffold(
          backgroundColor: const Color(0xFF201C2B),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            title: Text(l10n.callPageTitle),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 58,
                  backgroundColor: Color(0xFFE5E1FF),
                  child: Icon(Icons.person, size: 64, color: Color(0xFF5149D9)),
                ),
                const SizedBox(height: 24),
                Text(
                  widget.username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _getStateText(state, l10n),
                  style: const TextStyle(
                    color: Color(0xFFCCC8D8),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (state == CallState.ringing)
                      Padding(
                        padding: const EdgeInsets.only(right: 24),
                        child: IconButton.filled(
                          onPressed: () {
                            widget._meetingViewModel.acceptCall();
                          },
                          icon: const Icon(Icons.call),
                          iconSize: 32,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(18),
                          ),
                          tooltip: l10n.acceptCallTooltip,
                        ),
                      ),
                    IconButton.filled(
                      onPressed: () {
                        widget._meetingViewModel.endCall();
                      },
                      icon: const Icon(Icons.call_end_rounded),
                      iconSize: 32,
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFD94F5F),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(18),
                      ),
                      tooltip: l10n.endCallTooltip,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getStateText(CallState state, AppLocalizations l10n) {
    switch (state) {
      case CallState.calling:
        return l10n.callCallingStatus;
      case CallState.ringing:
        return l10n.callIncomingStatus;
      case CallState.accepted:
        return l10n.callConnectedStatus;
      case CallState.ended:
        return l10n.callEndedStatus;
    }
  }
}
