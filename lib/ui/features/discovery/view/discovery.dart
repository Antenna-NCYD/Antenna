import 'package:antenna/data/repositories/meeting_repository.dart';
import 'package:antenna/l10n/app_localizations.dart';
import 'package:antenna/ui/features/meeting/view_model/meeting_vm.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:antenna/data/model/discovered_peer.dart';
import 'package:antenna/ui/features/discovery/view_models/discovery_vm.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import 'package:antenna/ui/features/messaging/view/messages.dart';
import 'package:similarity/similarity.dart';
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
  String _searchQuery = '';

  Future<void> _loadGroups() async {
    final result = await widget.discoveryViewModel.getGroups();

    setState(() {
      groups = result;
    });
  }

  bool matchesSearch(String name, String query) {
    if (query.isEmpty) return true;

    name = name.toLowerCase().trim();
    query = query.toLowerCase().trim();

    if (name.contains(query)) return true;

    final words = name.split(RegExp(r'\s+'));

    for (final word in words) {
      final distance = dLStringDistance(word, query);

      final maxErrors = query.length >= 6 ? 2 : 1;

      if (distance <= maxErrors) {
        return true;
      }
    }

    return false;
  }

  void _openGroupPopup(BuildContext pageContext, DiscoveredPeer peer) {
    final l10n = AppLocalizations.of(pageContext)!;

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
                Text(l10n.selectGroupsLabel, textAlign: TextAlign.center),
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
              child: Text(l10n.closeButtonLabel),
            ),
          ],
        );
      },
    );
  }

  void _openGroupCreationPopup(BuildContext pageContext, DiscoveredPeer peer) {
    final l10n = AppLocalizations.of(pageContext)!;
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
                    labelText: l10n.groupNameLabel,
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
              child: Text(l10n.createGroupLabel),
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
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.discoveryPageTitle)),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Align(
              alignment: Alignment.center,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: SearchBar(
                  hintText: l10n.searchPeopleHint,
                  leading: const Icon(Icons.search),
                  padding: const WidgetStatePropertyAll<EdgeInsets>(
                    EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: widget.discoveryViewModel,
              builder: (context, _) {
                final peers = widget.discoveryViewModel.peers
                    .where((peer) => matchesSearch(peer.label, _searchQuery))
                    .toList();

                if (peers.isEmpty) {
                  return Center(child: Text(l10n.noPeopleFoundMessage));
                }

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
                            tooltip: l10n.callTooltip,
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.add_ic_call_rounded,
                              size: 20,
                            ),
                            tooltip: l10n.addContactTooltip,
                          ),
                          IconButton(
                            onPressed: () {
                              _openMessages(context, peer);
                            },
                            icon: const Icon(Icons.message_rounded, size: 20),
                            tooltip: l10n.messageTooltip,
                          ),
                          PopupMenuButton<ListTileTitleAlignment>(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: ListTileTitleAlignment.threeLine,
                                child: Text(l10n.createGroupLabel),
                                onTap: () {
                                  _openGroupCreationPopup(context, peer);
                                },
                              ),
                              PopupMenuItem(
                                value: ListTileTitleAlignment.threeLine,
                                child: Text(l10n.addToGroupLabel),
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
          ),
        ],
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
      final l10n = AppLocalizations.of(pageContext)!;

      ScaffoldMessenger.of(
        pageContext,
      ).showSnackBar(SnackBar(content: Text(l10n.openConversationError)));
      return;
    }

    final localPeerId = profile.peerId;
    final remotePeerId = peer.peerId;

    final conversationId = directConversationId(localPeerId, remotePeerId);

    final viewModel = MessagesViewModel(
      messagesRepository: messagesRepository,
      conversationId: conversationId,
      currentUserId: localPeerId,
      receiverId: remotePeerId,
      contactName: peer.label,
    );

    Navigator.push(
      pageContext,
      MaterialPageRoute(
        builder: (context) => MessagesScreen(viewModel: viewModel),
      ),
    );
  }
}
