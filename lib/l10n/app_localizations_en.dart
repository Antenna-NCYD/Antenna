// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageSaveError =>
      'Could not save the language preference. Please try again.';

  @override
  String get profileSectionTitle => 'Profile';

  @override
  String get profileLoadError => 'Unable to load this profile';

  @override
  String get usernameLabel => 'Username';

  @override
  String get peerIdLabel => 'Identifier (peer_id)';

  @override
  String get copyPeerIdTooltip => 'Copy peer ID';

  @override
  String get peerIdCopiedMessage => 'Peer ID copied';

  @override
  String get discoverySectionTitle => 'Discovery';

  @override
  String get localDiscoveryTitle => 'Local discovery';

  @override
  String get localDiscoverySubtitle => 'Find devices on the same network';

  @override
  String get externalDiscoveryTitle => 'External discovery';

  @override
  String get externalDiscoverySubtitle => 'Find peers over the Internet';

  @override
  String get inputOutputSectionTitle => 'Input / Output';

  @override
  String get microphoneLabel => 'Microphone';

  @override
  String get speakerLabel => 'Speaker';

  @override
  String get defaultMicrophoneOption => 'Default microphone';

  @override
  String get headsetMicrophoneOption => 'Headset microphone';

  @override
  String get defaultSpeakerOption => 'Default speaker';

  @override
  String get headphonesOption => 'Headphones';

  @override
  String get languageSectionTitle => 'Language';

  @override
  String get languageLabel => 'Language';
}
