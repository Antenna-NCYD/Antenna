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
  String get languageName => 'English';

  @override
  String get languageLabel => 'Language';

  @override
  String get contactsPageTitle => 'Contacts';

  @override
  String get contactsSectionTitle => 'Contacts';

  @override
  String get groupsSectionTitle => 'Groups';

  @override
  String get contactPopupContent => 'Choose what you want to do.';

  @override
  String get callTooltip => 'Call';

  @override
  String get addContactTooltip => 'Add contact';

  @override
  String get messageTooltip => 'Message';

  @override
  String get closeButtonLabel => 'Close';

  @override
  String get homeTitle => 'Messages';

  @override
  String get newGroupTooltip => 'New group';

  @override
  String get addPeople => 'Add members';

  @override
  String get groupName => 'Group name';

  @override
  String get noContactsYet => 'No contacts yet. Add people from Discovery.';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get add => 'Add';

  @override
  String createWithCount(int count) {
    return 'Create ($count)';
  }

  @override
  String addWithCount(int count) {
    return 'Add ($count)';
  }

  @override
  String get discoveryPageTitle => 'Discovery';

  @override
  String get searchPeopleHint => 'Search...';

  @override
  String get noPeopleFoundMessage => 'No people found.';

  @override
  String get createGroupLabel => 'Create group';

  @override
  String get addToGroupLabel => 'Add to group';

  @override
  String get selectGroupsLabel => 'Select group(s)';

  @override
  String get groupNameLabel => 'Group name';

  @override
  String get openConversationError =>
      'Unable to open the conversation : local identity not found.';

  @override
  String contactAddedMessage(String name) {
    return '$name added to your contacts';
  }

  @override
  String get createProfilePageTitle => 'Create your profile';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get createProfileButtonLabel => 'Create profile';

  @override
  String get navigationHomeLabel => 'Messages';

  @override
  String get navigationDiscoveryLabel => 'Discovery';

  @override
  String get navigationSettingsLabel => 'Settings';

  @override
  String get callPageTitle => 'Call';

  @override
  String get callCallingStatus => 'Calling...';

  @override
  String get callIncomingStatus => 'Receiving call';

  @override
  String get callConnectedStatus => 'Connected';

  @override
  String get callEndedStatus => 'Call terminated';

  @override
  String get acceptCallTooltip => 'Accept call';

  @override
  String get endCallTooltip => 'Hang up';

  @override
  String get messageEmptyError => 'Message can\'t be empty';

  @override
  String get messageTooLongError => 'Message is too long';

  @override
  String get messageSendError => 'Unable to send message. Try again!';

  @override
  String get noMessagesYet => 'No message yet';

  @override
  String get messageInputHint => 'Write your message...';

  @override
  String get sendMessageTooltip => 'Send';

  @override
  String get colorThemeSectionTitle => 'Color Theme';

  @override
  String get darkModeTitle => 'Dark Mode';

  @override
  String get editProfilePageTitle => 'Edit your profile';

  @override
  String get saveChangesButtonLabel => 'Save changes';

  @override
  String get profileUpdatedMessage => 'Profile updated';

  @override
  String errorWithDetailsMessage(String error) {
    return 'Error: $error';
  }

  @override
  String get noProfileFound => 'No profile found.';

  @override
  String get unexpectedErrorMessage => 'Something went wrong';

  @override
  String get unknownParticipant => 'Unknown';

  @override
  String get leaveGroupTitle => 'Leave this group?';

  @override
  String get leaveGroupAction => 'Leave group';

  @override
  String get removeContactTitle => 'Remove this contact?';

  @override
  String get removeContactAction => 'Remove contact';

  @override
  String get addContactAction => 'Add';

  @override
  String get contactAddedLabel => 'Added';

  @override
  String get noConversationsYet => 'No contacts yet';

  @override
  String get noConversationsHint =>
      'Add contacts from Discovery to start messaging.';

  @override
  String get dateToday => 'Today';

  @override
  String get dateYesterday => 'Yesterday';

  @override
  String get noPeopleFoundHint =>
      'People on your network show up here automatically.';

  @override
  String get detailsTooltip => 'Details';

  @override
  String get statusConnected => 'Connected';

  @override
  String get statusRelayed => 'Connected via relay';

  @override
  String get statusDisconnected => 'Disconnected';

  @override
  String get statusOffline => 'Offline';

  @override
  String get noConversationSelected =>
      'Pick a contact or a group to start messaging.';
}
