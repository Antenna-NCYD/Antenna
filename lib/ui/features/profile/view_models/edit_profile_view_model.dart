import 'package:flutter/foundation.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/profile.dart';

class EditProfileViewModel extends ChangeNotifier {
  EditProfileViewModel(this._profileRepository);

  final ProfileRepository _profileRepository;

  Future<void> updateProfileName(Profile profile, String newDisplayName) =>
      _profileRepository.editProfileName(profile, newDisplayName);
}
