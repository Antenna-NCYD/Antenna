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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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

  /// Label for the language selection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;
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
