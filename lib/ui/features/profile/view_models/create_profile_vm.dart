import 'package:flutter/foundation.dart';

import '../../../../data/repositories/profile_repository.dart';

class CreateProfileViewModel extends ChangeNotifier {
  CreateProfileViewModel(this._profileRepository);

  final ProfileRepository _profileRepository;

  bool _isSaving = false;

  bool get isSaving => _isSaving;

  Future<bool> createProfile(String displayName) async {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty || _isSaving) return false;

    _isSaving = true;
    notifyListeners();
    try {
      await _profileRepository.createProfile(trimmed);
      return true;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}
