import '../../domain/models/antenna_commands.g.dart';
import '../../domain/models/profile.dart';
import '../service/database/app_database.dart';
import '../service/network_service.dart';

class ProfileRepository {
  ProfileRepository(this._db, this._networkService);

  final AppDatabase _db;
  final NetworkService _networkService;

  Future<bool> anyProfile() {
    return _db.managers.profiles.exists();
  }

  Future<Profile> getProfile() {
    return _db.managers.profiles.getSingle();
  }

  Future<Profile> createProfile(String displayName) async {
    final profile = await _db.managers.profiles.createReturning(
      (profile) => profile(displayName: displayName),
    );
    await syncWithNetwork(profile);
    return profile;
  }

  Future<void> updateProfile(Profile profile) async {
    await _db.managers.profiles.replace(profile.toInsertable());
    await syncWithNetwork(profile);
  }

  Future<void> syncWithNetwork(Profile profile) {
    return _networkService.send(
      SyncProfileCommand(displayName: profile.displayName),
    );
  }
}
