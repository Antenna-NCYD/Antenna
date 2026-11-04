import 'dart:async';

import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/data/repositories/meeting_repository.dart';
import 'package:antenna/domain/models/group_chat.dart';
import 'package:antenna/ui/features/meeting/view_model/meeting_vm.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/profile_repository.dart';
import '../../../data/service/network_service.dart';
import '../../../data/service/webrtc_service.dart';
import '../../features/meeting/view/meeting.dart';
import '../../features/profile/view/create_profile.dart';
import '../../features/profile/view_models/create_profile_vm.dart';
import 'nav_bar.dart';

class AppStart extends StatefulWidget {
  const AppStart({super.key});

  @override
  State<AppStart> createState() => _AppStart();
}

class _AppStart extends State<AppStart> {
  final Logger _logger = Logger('antenna.startup');
  late final Future<bool> _hasProfile;

  StreamSubscription? _callSubscription;

  late final WebRTCService _webRTCService;

  @override
  void initState() {
    super.initState();

    _webRTCService = context.read<WebRTCService>();

    _hasProfile = _startWithExistingProfile(
      context.read<ProfileRepository>(),
      context.read<NetworkService>(),
    );

    _subToGroups(
      context.read<GroupRepository>(),
      context.read<ProfileRepository>(),
      context.read<NetworkService>(),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _listenForCalls();
    });
  }

  @override
  void dispose() {
    _callSubscription?.cancel();
    super.dispose();
  }

  Future<bool> _startWithExistingProfile(
    ProfileRepository profileRepository,
    NetworkService networkService,
  ) async {
    final profile = await profileRepository.getProfile();
    if (profile == null) {
      _logger.fine('No profile found, showing profile creation');
      return false;
    }

    _logger.fine('Profile found, checking identity');
    if (!await networkService.checkStartup(profile.peerId)) {
      _logger.warning(
        'No identity found for profile ${profile.peerId}, deleting the profile',
      );
      await profileRepository.deleteProfile();
      return false;
    }

    await profileRepository.syncWithNetwork(profile);
    networkService.start(profile.peerId);
    return true;
  }

  Future<void> _subToGroups(
      GroupRepository groupRepository,
      ProfileRepository profileRepository,
      NetworkService networkService,
  ) async {
    await groupRepository.fetchGroups();
    List<GroupChat> groups = await groupRepository.getGroups();

    if(groups.isEmpty) {
      return;
    }
    for (var group in groups) {
      groupRepository.subToGroup(group.chatId);
    }
  }

  void _listenForCalls() {
    _callSubscription = _webRTCService.callState.listen((state) {
      if (state == CallState.ringing && mounted) {
        final peerId = _webRTCService.remotePeerId;

        MeetingViewModel meetingVM = MeetingViewModel(
          context.read<MeetingRepository>(),
        );

        if (peerId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Meeting(
                meetingViewModel: meetingVM,
                username: peerId, // FIXME: En attendant
                peerId: peerId,
                isIncoming: true,
              ),
            ),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _hasProfile,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.data == true) return const NavBar();

        return CreateProfile(
          createProfileViewModel: CreateProfileViewModel(
            context.read<ProfileRepository>(),
            context.read<NetworkService>(),
          ),
        );
      },
    );
  }
}
