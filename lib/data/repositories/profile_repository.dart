import 'package:logging/logging.dart';

import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/profile.dart';
import '../rust/api/antenna_config.dart';
import '../rust/api/antenna_identity.dart';
import '../rust/api/model/peer_info.dart';
import '../service/database/app_database.dart';
import '../service/network_service.dart';

class ProfileRepository {
  ProfileRepository(this._db, this._networkService, this._antennaConfig);

  final AppDatabase _db;
  final NetworkService _networkService;
  final AntennaConfig _antennaConfig;
  final Logger _logger = Logger('antenna.profile.repository');

  Future<Profile?> getProfile() async {
    final profiles = await _db.managers.profiles.get();
    return profiles.firstOrNull;
  }

  Future<Profile> createProfile(String displayName) async {
    final peerId = await createIdentity(config: _antennaConfig);
    final profile = await _db.managers.profiles.createReturning(
      (profile) => profile(displayName: displayName, peerId: peerId),
    );
    _logger.info('Profile created as $peerId');
    await syncWithNetwork(profile);
    return profile;
  }

  Future<void> deleteProfile() {
    return _db.managers.profiles.delete();
  }

  Future<void> syncWithNetwork(Profile profile) {
    return _networkService.send(
      SyncProfileCommand(info: PeerInfo(displayName: profile.displayName)),
    );
  }
}
