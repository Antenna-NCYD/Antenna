import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/profile.dart';
import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/page_body.dart';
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
  late final SettingsViewModel _viewModel = SettingsViewModel(
    context.read<ProfileRepository>(),
  );

  void _openEditProfile(Profile profile) {
    final profileRepository = context.read<ProfileRepository>();

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => EditProfileScreen(
          viewModel: EditProfileViewModel(profileRepository),
          profile: profile,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.medium),
          children: [
            ProfileSection(
              profile: _viewModel.profile,
              onEditProfile: _openEditProfile,
            ),
            const DiscoverySection(),
            const ThemeSection(),
            const AudioSection(),
            const LanguageSection(),
          ],
        ),
      ),
    );
  }
}
