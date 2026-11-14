// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get languageSaveError =>
      'Impossible d’enregistrer la langue choisie. Veuillez réessayer.';

  @override
  String get profileSectionTitle => 'Profil';

  @override
  String get profileLoadError => 'Impossible de charger ce profil';

  @override
  String get usernameLabel => 'Nom d’utilisateur';

  @override
  String get peerIdLabel => 'Identifiant (peer_id)';

  @override
  String get copyPeerIdTooltip => 'Copier l’identifiant de pair';

  @override
  String get peerIdCopiedMessage => 'Identifiant de pair copié';

  @override
  String get discoverySectionTitle => 'Découverte';

  @override
  String get localDiscoveryTitle => 'Découverte locale';

  @override
  String get localDiscoverySubtitle =>
      'Trouver les appareils sur le même réseau';

  @override
  String get externalDiscoveryTitle => 'Découverte externe';

  @override
  String get externalDiscoverySubtitle => 'Trouver des pairs sur Internet';

  @override
  String get inputOutputSectionTitle => 'Entrée / Sortie';

  @override
  String get microphoneLabel => 'Microphone';

  @override
  String get speakerLabel => 'Haut-parleur';

  @override
  String get defaultMicrophoneOption => 'Microphone par défaut';

  @override
  String get headsetMicrophoneOption => 'Microphone de casque';

  @override
  String get defaultSpeakerOption => 'Haut-parleur par défaut';

  @override
  String get headphonesOption => 'Écouteurs';

  @override
  String get languageSectionTitle => 'Langue';

  @override
  String get languageLabel => 'Langue';
}
