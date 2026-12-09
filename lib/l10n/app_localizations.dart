import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// Title of the settings page.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Message shown when saving the selected app language fails.
  ///
  /// In en, this message translates to:
  /// **'Could not save the language preference. Please try again.'**
  String get languageSaveError;

  /// Title of the profile section in Settings.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileSectionTitle;

  /// Message shown when the local profile cannot be loaded.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this profile'**
  String get profileLoadError;

  /// Label for the local user display name.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// Label for the local peer identifier.
  ///
  /// In en, this message translates to:
  /// **'Identifier (peer_id)'**
  String get peerIdLabel;

  /// Tooltip for the button that copies the peer ID.
  ///
  /// In en, this message translates to:
  /// **'Copy peer ID'**
  String get copyPeerIdTooltip;

  /// Confirmation message shown after copying the peer ID.
  ///
  /// In en, this message translates to:
  /// **'Peer ID copied'**
  String get peerIdCopiedMessage;

  /// Title of the discovery section in Settings.
  ///
  /// In en, this message translates to:
  /// **'Discovery'**
  String get discoverySectionTitle;

  /// Title of the local discovery option.
  ///
  /// In en, this message translates to:
  /// **'Local discovery'**
  String get localDiscoveryTitle;

  /// Description of the local discovery option.
  ///
  /// In en, this message translates to:
  /// **'Find devices on the same network'**
  String get localDiscoverySubtitle;

  /// Title of the external discovery option.
  ///
  /// In en, this message translates to:
  /// **'External discovery'**
  String get externalDiscoveryTitle;

  /// Description of the external discovery option.
  ///
  /// In en, this message translates to:
  /// **'Find peers over the Internet'**
  String get externalDiscoverySubtitle;

  /// Title of the audio input and output section in Settings.
  ///
  /// In en, this message translates to:
  /// **'Input / Output'**
  String get inputOutputSectionTitle;

  /// Label for the microphone selection.
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get microphoneLabel;

  /// Label for the speaker selection.
  ///
  /// In en, this message translates to:
  /// **'Speaker'**
  String get speakerLabel;

  /// Option to use the default microphone.
  ///
  /// In en, this message translates to:
  /// **'Default microphone'**
  String get defaultMicrophoneOption;

  /// Option to use a headset microphone.
  ///
  /// In en, this message translates to:
  /// **'Headset microphone'**
  String get headsetMicrophoneOption;

  /// Option to use the default speaker.
  ///
  /// In en, this message translates to:
  /// **'Default speaker'**
  String get defaultSpeakerOption;

  /// Option to use headphones.
  ///
  /// In en, this message translates to:
  /// **'Headphones'**
  String get headphonesOption;

  /// Title of the language section in Settings.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSectionTitle;

  /// No description provided for @languageName.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// Label for the language selection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// Title of the Home page.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contactsPageTitle;

  /// Title of the contacts list.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contactsSectionTitle;

  /// Title of the groups list.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groupsSectionTitle;

  /// Temporary content shown in the contact pop-up window.
  ///
  /// In en, this message translates to:
  /// **'Choose what you want to do.'**
  String get contactPopupContent;

  /// Tooltip for the call button.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callTooltip;

  /// Tooltip for the add contact button.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get addContactTooltip;

  /// Tooltip for the message button.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageTooltip;

  /// Label for the button that closes the contact pop-up window.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButtonLabel;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get homeTitle;

  /// No description provided for @newGroupTooltip.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get newGroupTooltip;

  /// No description provided for @addPeople.
  ///
  /// In en, this message translates to:
  /// **'Add members'**
  String get addPeople;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get groupName;

  /// No description provided for @noContactsYet.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet. Add people from Discovery.'**
  String get noContactsYet;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @createWithCount.
  ///
  /// In en, this message translates to:
  /// **'Create ({count})'**
  String createWithCount(int count);

  /// No description provided for @addWithCount.
  ///
  /// In en, this message translates to:
  /// **'Add ({count})'**
  String addWithCount(int count);

  /// Title of the Discovery page.
  ///
  /// In en, this message translates to:
  /// **'Discovery'**
  String get discoveryPageTitle;

  /// Hint shown in the people search bar.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get searchPeopleHint;

  /// Message shown when no people match the search.
  ///
  /// In en, this message translates to:
  /// **'No people found.'**
  String get noPeopleFoundMessage;

  /// Label for the action that creates a group.
  ///
  /// In en, this message translates to:
  /// **'Create group'**
  String get createGroupLabel;

  /// Label for the action that adds a peer to a group.
  ///
  /// In en, this message translates to:
  /// **'Add to group'**
  String get addToGroupLabel;

  /// Title of the dialog used to select groups for a peer.
  ///
  /// In en, this message translates to:
  /// **'Select group(s)'**
  String get selectGroupsLabel;

  /// Label for the field used to enter a group name.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get groupNameLabel;

  /// Error shown when the local identity cannot be found before opening a conversation.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the conversation : local identity not found.'**
  String get openConversationError;

  /// No description provided for @contactAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} added to your contacts'**
  String contactAddedMessage(String name);

  /// Title of the profile creation page.
  ///
  /// In en, this message translates to:
  /// **'Create your profile'**
  String get createProfilePageTitle;

  /// Label for the display name field on the profile creation page.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayNameLabel;

  /// Label for the button that creates the local profile.
  ///
  /// In en, this message translates to:
  /// **'Create profile'**
  String get createProfileButtonLabel;

  /// Label for the Home page in the navigation menu.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get navigationHomeLabel;

  /// Label for the Discovery page in the navigation menu.
  ///
  /// In en, this message translates to:
  /// **'Discovery'**
  String get navigationDiscoveryLabel;

  /// Label for the Settings page in the navigation menu.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navigationSettingsLabel;

  /// Title of the call screen.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callPageTitle;

  /// Status shown while placing an outgoing call.
  ///
  /// In en, this message translates to:
  /// **'Calling...'**
  String get callCallingStatus;

  /// Status shown when receiving an incoming call.
  ///
  /// In en, this message translates to:
  /// **'Receiving call'**
  String get callIncomingStatus;

  /// Status shown when the call is connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get callConnectedStatus;

  /// Status shown when the call has ended.
  ///
  /// In en, this message translates to:
  /// **'Call terminated'**
  String get callEndedStatus;

  /// Tooltip for the button that accepts an incoming call.
  ///
  /// In en, this message translates to:
  /// **'Accept call'**
  String get acceptCallTooltip;

  /// Tooltip for the button that ends the call.
  ///
  /// In en, this message translates to:
  /// **'Hang up'**
  String get endCallTooltip;

  /// Error shown when attempting to send an empty message.
  ///
  /// In en, this message translates to:
  /// **'Message can\'t be empty'**
  String get messageEmptyError;

  /// Error shown when a message exceeds the allowed length.
  ///
  /// In en, this message translates to:
  /// **'Message is too long'**
  String get messageTooLongError;

  /// Error shown when sending a message fails.
  ///
  /// In en, this message translates to:
  /// **'Unable to send message. Try again!'**
  String get messageSendError;

  /// Message shown when the conversation has no messages.
  ///
  /// In en, this message translates to:
  /// **'No message yet'**
  String get noMessagesYet;

  /// Hint shown in the message input field.
  ///
  /// In en, this message translates to:
  /// **'Write your message...'**
  String get messageInputHint;

  /// Tooltip for the button that sends a message.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendMessageTooltip;

  /// No description provided for @colorThemeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Color Theme'**
  String get colorThemeSectionTitle;

  /// No description provided for @darkModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkModeTitle;

  /// No description provided for @editProfilePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your profile'**
  String get editProfilePageTitle;

  /// No description provided for @saveChangesButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChangesButtonLabel;

  /// No description provided for @profileUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdatedMessage;

  /// No description provided for @errorWithDetailsMessage.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithDetailsMessage(String error);

  /// No description provided for @noProfileFound.
  ///
  /// In en, this message translates to:
  /// **'No profile found.'**
  String get noProfileFound;

  /// Fallback message displayed when building a widget fails.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get unexpectedErrorMessage;

  /// Name shown for a sender that is not in the contacts.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownParticipant;

  /// No description provided for @leaveGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave this group?'**
  String get leaveGroupTitle;

  /// No description provided for @leaveGroupAction.
  ///
  /// In en, this message translates to:
  /// **'Leave group'**
  String get leaveGroupAction;

  /// No description provided for @removeContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this contact?'**
  String get removeContactTitle;

  /// No description provided for @removeContactAction.
  ///
  /// In en, this message translates to:
  /// **'Remove contact'**
  String get removeContactAction;

  /// No description provided for @addContactAction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addContactAction;

  /// No description provided for @contactAddedLabel.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get contactAddedLabel;

  /// No description provided for @noConversationsYet.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get noConversationsYet;

  /// No description provided for @noConversationsHint.
  ///
  /// In en, this message translates to:
  /// **'Add contacts from Discovery to start messaging.'**
  String get noConversationsHint;

  /// No description provided for @dateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dateToday;

  /// No description provided for @dateYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dateYesterday;

  /// No description provided for @noPeopleFoundHint.
  ///
  /// In en, this message translates to:
  /// **'People on your network show up here automatically.'**
  String get noPeopleFoundHint;

  /// No description provided for @detailsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsTooltip;

  /// No description provided for @statusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get statusConnected;

  /// No description provided for @statusRelayed.
  ///
  /// In en, this message translates to:
  /// **'Connected via relay'**
  String get statusRelayed;

  /// No description provided for @statusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get statusDisconnected;

  /// No description provided for @statusOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get statusOffline;

  /// No description provided for @noConversationSelected.
  ///
  /// In en, this message translates to:
  /// **'Pick a contact or a group to start messaging.'**
  String get noConversationSelected;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
