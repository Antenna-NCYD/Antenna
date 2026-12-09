import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/profile.dart';

class SettingsViewModel {
  SettingsViewModel(this._profileRepository);

  final ProfileRepository _profileRepository;

  late final Stream<Profile?> profile = _profileRepository.watchProfile();
}
