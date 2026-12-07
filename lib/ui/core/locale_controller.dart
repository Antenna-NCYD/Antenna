import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import '../../data/repositories/settings_repository.dart';
import '../../l10n/app_localizations.dart';

class LocaleController extends ChangeNotifier {
  static const Locale defaultLocale = Locale('en');

  LocaleController(
    this._settingsRepository, {
    Locale initialLocale = defaultLocale,
  }) {
    if (AppLocalizations.supportedLocales.contains(initialLocale)) {
      _locale = initialLocale;
    }
  }

  final SettingsRepository _settingsRepository;
  final Logger _logger = Logger('antenna.locale.controller');

  Locale _locale = defaultLocale;
  bool _isSaving = false;

  Locale get locale => _locale;
  bool get isSaving => _isSaving;

  Future<bool> setLocale(Locale newLocale) async {
    final supported = AppLocalizations.supportedLocales.contains(newLocale);

    if (!supported) return false;
    if (_isSaving) return false;

    if (_locale == newLocale) return true;

    _isSaving = true;
    notifyListeners();

    bool saved = false;

    try {
      await _settingsRepository.saveLanguageCode(newLocale.languageCode);

      _locale = newLocale;
      saved = true;
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to save the app language preference',
        error,
        stackTrace,
      );
    } finally {
      _isSaving = false;
      notifyListeners();
    }

    return saved;
  }

  Future<void> load() async {
    // Anglais utilisé si la préférence est absente ou non prise en charge.
    Locale loadedLocale = defaultLocale;

    try {
      final languageCode = await _settingsRepository.getLanguageCode();

      if (languageCode != null) {
        final savedLocale = Locale(languageCode);

        if (AppLocalizations.supportedLocales.contains(savedLocale)) {
          loadedLocale = savedLocale;
        }
      }
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to load the app language preference; using English',
        error,
        stackTrace,
      );
    }

    _locale = loadedLocale;
    notifyListeners();
  }
}
