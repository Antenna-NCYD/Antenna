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
  String get languageName => 'Français';

  @override
  String get languageLabel => 'Langue';

  @override
  String get contactsPageTitle => 'Contacts';

  @override
  String get contactsSectionTitle => 'Contacts';

  @override
  String get groupsSectionTitle => 'Groupes';

  @override
  String get contactPopupContent => 'Choisissez ce qui vous voulez faire svp.';

  @override
  String get callTooltip => 'Appeler';

  @override
  String get addContactTooltip => 'Ajouter un contact';

  @override
  String get messageTooltip => 'Message';

  @override
  String get closeButtonLabel => 'Fermer';

  @override
  String get homeTitle => 'Messages';

  @override
  String get newGroupTooltip => 'Nouveau groupe';

  @override
  String get addPeople => 'Ajouter des membres';

  @override
  String get groupName => 'Nom du groupe';

  @override
  String get noContactsYet =>
      'Aucun contact pour l’instant. Ajoutez des personnes depuis Découverte.';

  @override
  String get cancel => 'Annuler';

  @override
  String get create => 'Créer';

  @override
  String get add => 'Ajouter';

  @override
  String createWithCount(int count) {
    return 'Créer ($count)';
  }

  @override
  String addWithCount(int count) {
    return 'Ajouter ($count)';
  }

  @override
  String get discoveryPageTitle => 'Découverte';

  @override
  String get searchPeopleHint => 'Rechercher...';

  @override
  String get noPeopleFoundMessage => 'Aucune personne trouvée.';

  @override
  String get createGroupLabel => 'Créer un groupe';

  @override
  String get addToGroupLabel => 'Ajouter à un groupe';

  @override
  String get selectGroupsLabel => 'Sélectionner un ou plusieurs groupes';

  @override
  String get groupNameLabel => 'Nom du groupe';

  @override
  String get openConversationError =>
      'Impossible d’ouvrir la conversation : identité locale introuvable.';

  @override
  String contactAddedMessage(String name) {
    return '$name a été ajouté à vos contacts';
  }

  @override
  String get createProfilePageTitle => 'Créez votre profil';

  @override
  String get displayNameLabel => 'Nom affiché';

  @override
  String get createProfileButtonLabel => 'Créer le profil';

  @override
  String get navigationHomeLabel => 'Messages';

  @override
  String get navigationDiscoveryLabel => 'Découverte';

  @override
  String get navigationSettingsLabel => 'Paramètres';

  @override
  String get callPageTitle => 'Appel';

  @override
  String get callCallingStatus => 'Appel en cours...';

  @override
  String get callIncomingStatus => 'Appel entrant';

  @override
  String get callConnectedStatus => 'Connecté';

  @override
  String get callEndedStatus => 'Appel terminé';

  @override
  String get acceptCallTooltip => 'Accepter l’appel';

  @override
  String get endCallTooltip => 'Raccrocher';

  @override
  String get messageEmptyError => 'Le message ne peut pas être vide.';

  @override
  String get messageTooLongError => 'Le message est trop long.';

  @override
  String get messageSendError =>
      'Impossible d’envoyer le message. Veuillez réessayer.';

  @override
  String get noMessagesYet => 'Aucun message pour le moment';

  @override
  String get messageInputHint => 'Écrivez votre message...';

  @override
  String get sendMessageTooltip => 'Envoyer';

  @override
  String get colorThemeSectionTitle => 'Thème de couleur';

  @override
  String get darkModeTitle => 'Mode sombre';

  @override
  String get editProfilePageTitle => 'Modifier votre profil';

  @override
  String get saveChangesButtonLabel => 'Enregistrer les modifications';

  @override
  String get profileUpdatedMessage => 'Profil mis à jour';

  @override
  String errorWithDetailsMessage(String error) {
    return 'Erreur : $error';
  }

  @override
  String get noProfileFound => 'Aucun profil trouvé.';

  @override
  String get unexpectedErrorMessage => 'Une erreur est survenue.';

  @override
  String get unknownParticipant => 'Inconnu';

  @override
  String get leaveGroupTitle => 'Quitter ce groupe ?';

  @override
  String get leaveGroupAction => 'Quitter le groupe';

  @override
  String get removeContactTitle => 'Retirer ce contact ?';

  @override
  String get removeContactAction => 'Retirer le contact';

  @override
  String get addContactAction => 'Ajouter';

  @override
  String get contactAddedLabel => 'Ajouté';

  @override
  String get noConversationsYet => 'Aucun contact';

  @override
  String get noConversationsHint =>
      'Ajoutez des contacts depuis la découverte pour envoyer des messages.';

  @override
  String get dateToday => 'Aujourd\'hui';

  @override
  String get dateYesterday => 'Hier';

  @override
  String get noPeopleFoundHint =>
      'Les personnes de votre réseau apparaissent ici automatiquement.';

  @override
  String get detailsTooltip => 'Détails';

  @override
  String get statusConnected => 'Connecté';

  @override
  String get statusRelayed => 'Connecté via un relais';

  @override
  String get statusDisconnected => 'Déconnecté';

  @override
  String get statusOffline => 'Hors ligne';

  @override
  String get noConversationSelected =>
      'Choisissez un contact ou un groupe pour envoyer un message.';
}
