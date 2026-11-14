import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  SettingsRepository(this._preferences);

  static const String _languageCodeKey = 'app_language_code';

  final SharedPreferencesAsync _preferences;

  Future<String?> getLanguageCode() {
    return _preferences.getString(_languageCodeKey);
  }

  Future<void> saveLanguageCode(String languageCode) {
    return _preferences.setString(_languageCodeKey, languageCode);
  }
}
