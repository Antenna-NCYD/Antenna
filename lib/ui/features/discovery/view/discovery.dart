import 'package:antenna/data/repositories/meeting_repository.dart';
import 'package:antenna/ui/features/meeting/view_model/meeting_vm.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:antenna/data/model/discovered_peer.dart';
import 'package:antenna/ui/features/discovery/view_models/discovery_vm.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/ui/features/messaging/view/messages.dart';
import 'package:antenna/ui/features/messaging/view_models/messages_vm.dart';
import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/domain/models/direct_conversation.dart';

import '../../../../domain/models/group_chat.dart';
import '../../meeting/view/meeting.dart';

class Discovery extends StatefulWidget {
  const Discovery({super.key, required this.discoveryViewModel});
  final DiscoveryViewModel discoveryViewModel;

  @override
  State<Discovery> createState() => _Discovery();
}

class _Discovery extends State<Discovery> {
  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  List<GroupChat> groups = [];

  Future<void> _loadGroups() async {
    final result = await widget.discoveryViewModel.getGroups();

    setState(() {
      groups = result;
    });
  }

  void _openGroupPopup(BuildContext pageContext, DiscoveredPeer peer) {
    showDialog(
      context: pageContext,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          title: Center(child: Text(peer.label)),
          content: SizedBox(
            width: double.maxFinite,
            height: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Select group(s)', textAlign: TextAlign.center),
                const SizedBox(height: 12),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: groups.length,
                    itemBuilder: (context, index) {
                      final group = groups[index];

                      return ListTile(
                        title: Text(group.name),
                        onTap: () {
                          widget.discoveryViewModel.inviteToGroupChat(
                            chatID: group.chatId,
                            peerID: peer.peerId,
                            groupName: group.name,
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _openGroupCreationPopup(BuildContext pageContext, DiscoveredPeer peer) {
    final controller = TextEditingController();
    showDialog(
      context: pageContext,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          title: Center(child: Text(peer.label)),
          content: SizedBox(
            width: double.maxFinite,
            height: 100,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Group name',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                widget.discoveryViewModel.createGroup(
                  peerID: peer.peerId,
                  name: controller.text,
                );
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Create group'),
            ),
          ],
        );
      },
    );
  }

  MaterialPageRoute<dynamic> _createMeeting(DiscoveredPeer peer) {
    return MaterialPageRoute(
      builder: (context) {
        MeetingViewModel meetingVM = MeetingViewModel(
          context.read<MeetingRepository>(),
        );
        return Meeting(
          meetingViewModel: meetingVM,
          username: peer.label,
          peerId: peer.peerId,
        );
      },
    );
  }

  ListTileTitleAlignment? titleAlignment;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Discovery')),
      body: ListenableBuilder(
        listenable: widget.discoveryViewModel,
        builder: (context, _) {
          final peers = widget.discoveryViewModel.peers;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: peers.length,
            itemBuilder: (context, index) {
              final peer = peers[index];

              return ListTile(
                title: Text(peer.label),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(context, _createMeeting(peer));
                      },
                      icon: const Icon(Icons.call, size: 20),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Call',
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.add_ic_call_rounded, size: 20),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Add contact',
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      onPressed: () {
                        _openMessages(context, peer);
                      },
                      icon: const Icon(Icons.message_rounded, size: 20),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Message',
                    ),
                    const SizedBox(width: 4),
                    PopupMenuButton<ListTileTitleAlignment>(
                      onSelected: (ListTileTitleAlignment? value) {
                        setState(() {
                          titleAlignment = value;
                        });
                      },
                      itemBuilder: (BuildContext context) =>
                          <PopupMenuEntry<ListTileTitleAlignment>>[
                            PopupMenuItem<ListTileTitleAlignment>(
                              value: ListTileTitleAlignment.threeLine,
                              child: const Text('Create group'),
                              onTap: () {
                                _openGroupCreationPopup(context, peer);
                              },
                            ),
                            PopupMenuItem<ListTileTitleAlignment>(
                              value: ListTileTitleAlignment.threeLine,
                              child: const Text('Add to group'),
                              onTap: () {
                                _openGroupPopup(context, peer);
                              },
                            ),
                          ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _openMessages(
    BuildContext pageContext,
    DiscoveredPeer peer,
  ) async {
    final profileRepository = pageContext.read<ProfileRepository>();
    final messagesRepository = pageContext.read<MessagesRepository>();

    final profile = await profileRepository.getProfile();

    if (!pageContext.mounted) {
      return;
    }

    if (profile == null || profile.peerId.isEmpty) {
      ScaffoldMessenger.of(pageContext).showSnackBar(
        const SnackBar(
          content: Text(
            'Impossible to open the conversation : local identity not found.',
          ),
        ),
      );
      return;
    }

    final localPeerId = profile.peerId;
    final remotePeerId = peer.peerId;

    final conversationId = directConversationId(localPeerId, remotePeerId);

    Navigator.push(
      pageContext,
      MaterialPageRoute(
        builder: (context) => MessagesScreen(
          viewModel: MessagesViewModel(
            messagesRepository: messagesRepository,
            conversationId: conversationId,
            currentUserId: localPeerId,
            receiverId: remotePeerId,
            contactName: peer.label,
          ),
        ),
      ),
    );
  }
}
