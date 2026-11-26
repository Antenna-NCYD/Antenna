import 'package:antenna/ui/features/profile/view_models/edit_profile_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:antenna/data/repositories/profile_repository.dart';
import 'package:antenna/domain/models/profile.dart';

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
    'Default microphone',
    'Headset microphone',
  ];

  static const List<String> _speakers = ['Default speaker', 'Headphones'];
  static const List<String> _languages = ['English', 'Français'];

  String microphone = _microphones.first;
  String speaker = _speakers.first;
  String language = _languages.first;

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
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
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
                    return const _SectionCard(
                      title: 'Profile',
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
                    return const _SectionCard(
                      title: 'Profile',
                      children: [
                        ListTile(
                          leading: Icon(Icons.error_outline),
                          title: Text('Unable to load this profile'),
                        ),
                      ],
                    );
                  }
                  final name = profile.displayName.trim();

                  return _SectionCard(
                    title: 'Profile',
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            name.isEmpty
                                ? '?'
                                : name.characters.first.toUpperCase(),
                          ),
                        ),
                        title: const Text('Username'),
                        subtitle: Text(profile.displayName),
                        trailing: Icon(Icons.arrow_forward_ios_rounded),
                        onTap: () => _openEditProfile(context),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.badge_outlined),
                        title: const Text('Identifier (peer_id)'),
                        subtitle: Text(
                          profile.peerId,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.copy),
                          tooltip: 'Copy peer ID',
                          onPressed: () async {
                            await Clipboard.setData(
                              ClipboardData(text: profile.peerId),
                            );

                            if (!context.mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Peer ID copied')),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
              _SectionCard(
                title: 'Discovery',
                children: [
                  SwitchListTile(
                    secondary: const Icon(Icons.wifi_tethering),
                    title: const Text('Local discovery'),
                    subtitle: const Text('Find devices on the same network'),
                    value: localDiscovery,
                    onChanged: (value) =>
                        setState(() => localDiscovery = value),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const Icon(Icons.public),
                    title: const Text('External discovery'),
                    subtitle: const Text('Find peers over the Internet'),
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
                title: 'Input / Output',
                children: [
                  ListTile(
                    leading: const Icon(Icons.mic_none),
                    title: const Text('Microphone'),
                    trailing: _dropdown(
                      microphone,
                      _microphones,
                      (value) => setState(() => microphone = value),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.volume_up_outlined),
                    title: const Text('Speaker'),
                    trailing: _dropdown(
                      speaker,
                      _speakers,
                      (value) => setState(() => speaker = value),
                    ),
                  ),
                ],
              ),
              _SectionCard(
                title: 'Language',
                children: [
                  ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text('language'),
                    trailing: _dropdown(
                      language,
                      _languages,
                      (value) => setState(() => language = value),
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
    void Function(String) onChanged,
  ) {
    return DropdownButton<String>(
      value: val,
      underline: const SizedBox.shrink(),
      focusColor: Colors.transparent,
      items: [
        for (final option in options)
          DropdownMenuItem(value: option, child: Text(option)),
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

