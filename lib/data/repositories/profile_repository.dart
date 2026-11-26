import 'package:drift/src/runtime/data_class.dart';
import 'package:logging/logging.dart';

import '../../domain/models/profile.dart';
import '../rust/api/antenna_config.dart';
import '../rust/api/antenna_identity.dart';
import '../service/database/app_database.dart';

class ProfileRepository {
  ProfileRepository(this._db, this._antennaConfig);

  final AppDatabase _db;

  final AntennaConfig _antennaConfig;
  final Logger _logger = Logger('antenna.profile.repository');

  Future<Profile?> getProfile() async =>
      (await _db.managers.profiles.get()).firstOrNull;

  Future<bool> hasValidIdentity(Profile profile) =>
      hasIdentity(config: _antennaConfig, peerId: profile.peerId);

  Future<void> createProfile(String displayName) async {
    final peerId = await createIdentity(config: _antennaConfig);
    await _db.managers.profiles.create(
      (profile) => profile(displayName: displayName, peerId: peerId),
    );
    _logger.info('Profile created as $peerId');
  }

  Future<void> deleteProfile(Profile profile) => _db.managers.profiles
      .filter((profiles) => profiles.id(profile.id))
      .delete();

  Future<void> editProfileName(Profile profile, String newDisplayName) async {
    _db.managers.profiles
      .filter((profiles) => profiles.id(profile.id))
      .update(
        (o) => o(
          displayName: Value(newDisplayName),
          peerId: Value(profile.peerId),
        ),
      );
  }
}
