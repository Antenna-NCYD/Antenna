import 'package:antenna/ui/features/profile/view_models/edit_profile_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/domain/models/profile.dart';
import 'package:antenna/l10n/app_localizations.dart';
import 'package:antenna/ui/core/ui/locale_controller.dart';

import '../../../core/themes/theme_modifier.dart';
import '../../profile/view/edit_profile.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _Settings();
}

class _Settings extends State<Settings> {
  // TODO: temporary values will be replaced when the page is connected.
  Future<Profile?>? _profileFuture;
  late final themeNotifier = context.watch<ThemeNotifier>();
  @override
  void initState() {
    super.initState();
    _profileFuture = context.read<ProfileRepository>().getProfile();
  }

  void _refresh() {
    setState(() {
      _profileFuture = context.read<ProfileRepository>().getProfile();
    });
  }

  bool localDiscovery = true;
  bool externalDiscovery = false;

  static const List<String> _microphones = [
    'defaultMicrophone',
    'headsetMicrophone',
  ];

  static const List<String> _speakers = ['defaultSpeaker', 'headphones'];

  String microphone = _microphones.first;
  String speaker = _speakers.first;

  String _audioOptionsLabel(String value, AppLocalizations l10n) {
    switch (value) {
      case 'defaultMicrophone':
        return l10n.defaultMicrophoneOption;
      case 'headsetMicrophone':
        return l10n.headsetMicrophoneOption;
      case 'defaultSpeaker':
        return l10n.defaultSpeakerOption;
      case 'headphones':
        return l10n.headphonesOption;
      default:
        return value;
    }
  }

  String _languageLabel(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      case 'fr':
        return 'Français';
      default:
        return locale.toLanguageTag();
    }
  }

  Future<void> _openEditProfile(BuildContext context) async {
    final profileRepository = context.read<ProfileRepository>();

    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfile(
          editProfileViewModel: EditProfileViewModel(profileRepository),
        ),
      ),
    );

    if (updated == true && mounted) {
      _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeController = context.watch<LocaleController>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              FutureBuilder<Profile?>(
                future: _profileFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return _SectionCard(
                      title: l10n.profileSectionTitle,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ],
                    );
                  }

                  final profile = snapshot.data;

                  if (snapshot.hasError || profile == null) {
                    return _SectionCard(
                      title: l10n.profileSectionTitle,
                      children: [
                        ListTile(
                          leading: Icon(Icons.error_outline),
                          title: Text(l10n.profileLoadError),
                        ),
                      ],
                    );
                  }
                  final name = profile.displayName.trim();

                  return _SectionCard(
                    title: l10n.profileSectionTitle,
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            name.isEmpty
                                ? '?'
                                : name.characters.first.toUpperCase(),
                          ),
                        ),
                        title: Text(l10n.usernameLabel),
                        subtitle: Text(profile.displayName),
                        trailing: Icon(Icons.arrow_forward_ios_rounded),
                        onTap: () => _openEditProfile(context),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.badge_outlined),
                        title: Text(l10n.peerIdLabel),
                        subtitle: Text(
                          profile.peerId,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.copy),
                          tooltip: l10n.copyPeerIdTooltip,
                          onPressed: () async {
                            await Clipboard.setData(
                              ClipboardData(text: profile.peerId),
                            );

                            if (!context.mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.peerIdCopiedMessage)),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
              _SectionCard(
                title: l10n.discoverySectionTitle,
                children: [
                  SwitchListTile(
                    secondary: const Icon(Icons.wifi_tethering),
                    title: Text(l10n.localDiscoveryTitle),
                    subtitle: Text(l10n.localDiscoverySubtitle),
                    value: localDiscovery,
                    onChanged: (value) =>
                        setState(() => localDiscovery = value),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.public),
                    title: Text(l10n.externalDiscoveryTitle),
                    subtitle: Text(l10n.externalDiscoverySubtitle),
                    value: externalDiscovery,
                    onChanged: (value) =>
                        setState(() => externalDiscovery = value),
                  ),
                ],
              ),
              _SectionCard(
                title: 'Color Theme',
                children: [
                  SwitchListTile(
                    secondary: const Icon(Icons.nightlight_outlined),
                    title: const Text('Dark Mode'),
                    value: themeNotifier.isDarkMode,
                    onChanged: (_) => themeNotifier.toggleTheme(),
                  ),
                ],
              ),
              _SectionCard(
                title: l10n.inputOutputSectionTitle,
                children: [
                  ListTile(
                    leading: const Icon(Icons.mic_none),
                    title: Text(l10n.microphoneLabel),
                    trailing: _dropdown(
                      microphone,
                      _microphones,
                      l10n,
                      (value) => setState(() => microphone = value),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.volume_up_outlined),
                    title: Text(l10n.speakerLabel),
                    trailing: _dropdown(
                      speaker,
                      _speakers,
                      l10n,
                      (value) => setState(() => speaker = value),
                    ),
                  ),
                ],
              ),
              _SectionCard(
                title: l10n.languageSectionTitle,
                children: [
                  ListTile(
                    leading: const Icon(Icons.language),
                    title: Text(l10n.languageSectionTitle),
                    trailing: DropdownButton<String>(
                      value: localeController.locale.languageCode,
                      underline: const SizedBox.shrink(),
                      focusColor: Colors.transparent,
                      items: [
                        for (final locale in AppLocalizations.supportedLocales)
                          DropdownMenuItem<String>(
                            value: locale.languageCode,
                            child: Text(_languageLabel(locale)),
                          ),
                      ],

                      onChanged: localeController.isSaving
                          ? null
                          : (languageCode) async {
                              if (languageCode == null) return;

                              final saved = await localeController.setLocale(
                                Locale(languageCode),
                              );

                              if (!context.mounted) return;

                              if (!saved) {
                                final current = AppLocalizations.of(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(current.languageSaveError),
                                  ),
                                );
                              }
                            },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dropdown(
    String val,
    List<String> options,
    AppLocalizations l10n,
    void Function(String) onChanged,
  ) {
    return DropdownButton<String>(
      value: val,
      underline: const SizedBox.shrink(),
      focusColor: Colors.transparent,
      items: [
        for (final option in options)
          DropdownMenuItem(
            value: option,
            child: Text(_audioOptionsLabel(option, l10n)),
          ),
      ],
      onChanged: (newValue) => onChanged(newValue!),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            clipBehavior: Clip.antiAlias,
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
