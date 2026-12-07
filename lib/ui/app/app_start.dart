import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_bootstrapper.dart';
import '../../config/dependencies.dart';
import '../../config/environment.dart';
import '../../config/logging.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/rust/api/antenna_config.dart';
import '../../data/service/database/app_database.dart';
import '../features/profile/view/create_profile_screen.dart';
import '../features/profile/view_models/create_profile_view_model.dart';
import 'startup_loading.dart';

enum StartupStep { loading, profileCreation }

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
    setState(() {
      _startup = _start();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AppStartup>(
      future: _startup,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return _startupScreen(StartupStep.loading, const StartupLoading());
        }
        return switch (snapshot.requireData) {
          ProfileRequired() => _startupScreen(
            StartupStep.profileCreation,
            CreateProfileScreen(
              viewModel: CreateProfileViewModel(_profileRepository),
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

  Widget _startupScreen(StartupStep step, Widget screen) {
    return Navigator(
      key: ValueKey(step),
      onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => screen),
    );
  }
}
