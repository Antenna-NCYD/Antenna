import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/profile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../profile/view/edit_profile_screen.dart';
import '../../profile/view_models/edit_profile_view_model.dart';
import '../view_models/settings_view_model.dart';
import 'sections/audio_section.dart';
import 'sections/discovery_section.dart';
import 'sections/language_section.dart';
import 'sections/profile_section.dart';
import 'sections/theme_section.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final SettingsViewModel _viewModel;
  late Future<Profile?> _profileFuture;

  @override
  void initState() {
    super.initState();
    _viewModel = SettingsViewModel(context.read<ProfileRepository>());
    _profileFuture = _viewModel.getProfile();
  }

  void _refreshProfile() {
    setState(() => _profileFuture = _viewModel.getProfile());
  }

  Future<void> _openEditProfile() async {
    final profileRepository = context.read<ProfileRepository>();

    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(
          viewModel: EditProfileViewModel(profileRepository),
        ),
      ),
    );

    if (updated == true && mounted) _refreshProfile();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.medium),
            children: [
              ProfileSection(
                profileFuture: _profileFuture,
                onEditProfile: _openEditProfile,
              ),
              const DiscoverySection(),
              const ThemeSection(),
              const AudioSection(),
              const LanguageSection(),
            ],
          ),
        ),
      ),
    );
  }
}
