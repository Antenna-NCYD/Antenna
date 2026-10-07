import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../data/repositories/meeting_repository.dart';

class CallPage extends StatefulWidget {
  const CallPage({
    super.key,
    required this.username,
    required this.peerId,
    this.isIncoming = false,
  });

  final String username;
  final String peerId;
  final bool isIncoming;

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  late final MeetingRepository _meetingRepository;

  @override
  void initState() {
    super.initState();
    _meetingRepository = context.read<MeetingRepository>();
    if (!widget.isIncoming) {
      _meetingRepository.startCall(widget.peerId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String>(
      stream: _meetingRepository.callState,
      builder: (context, snapshot) {
        final state = snapshot.data ?? (widget.isIncoming ? 'ringing' : 'calling');

        if (state == 'ended') {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) Navigator.pop(context);
          });
        }

        return Scaffold(
          backgroundColor: const Color(0xFF201C2B),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            title: const Text('Appel'),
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
                  _getStateText(state),
                  style: const TextStyle(color: Color(0xFFCCC8D8), fontSize: 16),
                ),
                const SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (state == 'ringing')
                      Padding(
                        padding: const EdgeInsets.only(right: 24),
                        child: IconButton.filled(
                          onPressed: () {
                            _meetingRepository.acceptCall();
                          },
                          icon: const Icon(Icons.call),
                          iconSize: 32,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(18),
                          ),
                          tooltip: 'Accepter',
                        ),
                      ),
                    IconButton.filled(
                      onPressed: () {
                        _meetingRepository.endCall();
                      },
                      icon: const Icon(Icons.call_end_rounded),
                      iconSize: 32,
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFD94F5F),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(18),
                      ),
                      tooltip: 'Raccrocher',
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

  String _getStateText(String state) {
    switch (state) {
      case 'calling':
        return 'Calling...';
      case 'ringing':
        return 'Receiving call';
      case 'accepted':
        return 'Connected';
      case 'ended':
        return 'Call terminated';
      default:
        return 'Preparing to call';
    }
  }
}
