import 'package:flutter/foundation.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../data/service/network_service.dart';

class CreateProfileViewModel extends ChangeNotifier {
  CreateProfileViewModel(this._profileRepository, this._networkService);

  final ProfileRepository _profileRepository;
  final NetworkService _networkService;

  bool _isSaving = false;

  bool get isSaving => _isSaving;

  Future<bool> createProfile(String displayName) async {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty || _isSaving) return false;

    _isSaving = true;
    notifyListeners();

    try {
      final profile = await _profileRepository.createProfile(trimmed);
      _networkService.start(profile.peerId);
      return true;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}
