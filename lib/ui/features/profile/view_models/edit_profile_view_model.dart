import 'package:flutter/cupertino.dart';
import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/profile.dart';

class EditProfileViewModel extends ChangeNotifier {
  EditProfileViewModel(this._profileRepository);

  final ProfileRepository _profileRepository;

  Future<Profile?> getProfile() {
    return _profileRepository.getProfile();
  }

  Future<void> updateProfileName(Profile profile, String newDisplayName) async {
    await _profileRepository.editProfileName(profile, newDisplayName);
  }
}
