import 'dart:async';

import 'package:antenna/data/repositories/conversation_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/app_bootstrapper.dart';
import '../../../config/dependencies.dart';
import '../../../config/environment.dart';
import '../../../config/logging.dart';
import '../../../data/repositories/meeting_repository.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/rust/api/antenna_config.dart';
import '../../../data/service/database/app_database.dart';
import '../../../data/service/webrtc_service.dart';
import '../../features/meeting/view/meeting.dart';
import '../../features/meeting/view_model/meeting_vm.dart';
import '../../features/profile/view/create_profile.dart';
import '../../features/profile/view_models/create_profile_vm.dart';
import 'nav_bar.dart';

class AppStart extends StatefulWidget {
  const AppStart({
    super.key,
    required this.config,
    required this.database,
    required this.antennaConfig,
    required this.navigator,
  });

  final AppConfig config;
  final AppDatabase database;
  final AntennaConfig antennaConfig;
  final Widget? navigator;

  @override
  State<AppStart> createState() => _AppStart();
}

class _AppStart extends State<AppStart> {
  late final ProfileRepository _profileRepository;
  late final AppBootstrapper _bootstrapper;
  late Future<AppStartup> _startup;

  @override
  void initState() {
    super.initState();
    _profileRepository = ProfileRepository(
      widget.database,
      widget.antennaConfig,
    );
    _bootstrapper = AppBootstrapper(_profileRepository, widget.antennaConfig);
    _startup = _start();
  }

  Future<AppStartup> _start() async {
    try {
      return await _bootstrapper.start();
    } catch (error, stackTrace) {
      return exitOnFatalError('Startup failed', error, stackTrace);
    }
  }

  void _restart() {
    setState(() => _startup = _start());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AppStartup>(
      future: _startup,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return _startupScreen(
            'loading',
            const Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }
        return switch (snapshot.requireData) {
          ProfileRequired() => _startupScreen(
            'profile-creation',
            CreateProfile(
              createProfileViewModel: CreateProfileViewModel(
                _profileRepository,
              ),
              onProfileCreated: _restart,
            ),
          ),
          EngineReady(:final networkService) => MultiProvider(
            providers: providers(
              config: widget.config,
              database: widget.database,
              antennaConfig: widget.antennaConfig,
              profileRepository: _profileRepository,
              networkService: networkService,
            ),
            child: widget.navigator,
          ),
        };
      },
    );
  }

  Widget _startupScreen(String name, Widget screen) {
    return Navigator(
      key: ValueKey(name),
      onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => screen),
    );
  }
}

class AppSession extends StatefulWidget {
  const AppSession({super.key});

  @override
  State<AppSession> createState() => _AppSessionState();
}

class _AppSessionState extends State<AppSession> {
  late final StreamSubscription<CallState> _callSubscription;

  @override
  void initState() {
    super.initState();
    final webRTCService = context.read<WebRTCService>();

    _subToGroups(context.read<ConversationRepository>());

    _callSubscription = webRTCService.callState.listen((state) {
      if (state == CallState.ringing && mounted) {
        final peerId = webRTCService.remotePeerId;
        if (peerId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Meeting(
                meetingViewModel: MeetingViewModel(
                  context.read<MeetingRepository>(),
                ),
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

  Future<void> _subToGroups(
    ConversationRepository conversationRepository,
  ) async {
    await conversationRepository.getAll();
    /*final groups = await groupRepository.getGroups();
    for (final group in groups) {
      await groupRepository.subToGroup(group.chatId);
    }*/
  }

  @override
  void dispose() {
    _callSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const NavBar();
}
