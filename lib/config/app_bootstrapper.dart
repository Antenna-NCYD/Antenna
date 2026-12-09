import 'package:flutter_rust_bridge/flutter_rust_bridge.dart';
import 'package:logging/logging.dart';

import '../data/repositories/profile_repository.dart';
import '../data/rust/api/antenna_config.dart';
import '../data/rust/api/antenna_domain_event.dart';
import '../data/rust/api/antenna_engine.dart';
import '../data/rust/api/model/peer_profile.dart';
import '../data/service/network_service.dart';

sealed class AppStartup {}

final class ProfileRequired extends AppStartup {}

final class EngineReady extends AppStartup {
  EngineReady(this.networkService);

  final NetworkService networkService;
}

class AppBootstrapper {
  AppBootstrapper(this._profileRepository, this._antennaConfig);

  final ProfileRepository _profileRepository;
  final AntennaConfig _antennaConfig;
  final Logger _logger = Logger('antenna.AppBootstrapper');

  Future<AppStartup> start() async {
    final profile = await _profileRepository.getProfile();
    if (profile == null) {
      _logger.fine('No profile found, showing profile creation');
      return ProfileRequired();
    }

    _logger.fine('Profile found, checking identity');
    if (!await _profileRepository.hasValidIdentity(profile)) {
      _logger.warning(
        'No identity found for profile ${profile.peerId}, deleting the profile',
      );
      await _profileRepository.deleteProfile(profile);
      return ProfileRequired();
    }

    _logger.info('Starting network');
    final events = RustStreamSink<AntennaDomainEvent>();
    final engine = await AntennaEngineHandle.start(
      setup: AntennaEngineSetup(
        config: _antennaConfig,
        peerId: profile.peerId,
        profile: PeerProfile(displayName: profile.displayName),
        events: events,
      ),
    );
    return EngineReady(
      NetworkService(engine, events.stream, localPeerId: profile.peerId),
    );
  }
}
