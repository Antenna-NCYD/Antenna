import 'package:flutter/material.dart';

import '../../../../domain/models/profile.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/initial_avatar.dart';
import '../view_models/edit_profile_view_model.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.viewModel});

  final EditProfileViewModel viewModel;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  late final Future<Profile?> _profileFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    widget.viewModel.dispose();
    super.dispose();
  }

  Future<Profile?> _loadProfile() async {
    final profile = await widget.viewModel.getProfile();
    if (profile != null) _nameController.text = profile.displayName;
    return profile;
  }

  Future<void> _save(Profile profile) async {
    if (_nameController.text.trim().isEmpty) return;

    await widget.viewModel.updateProfileName(profile, _nameController.text);
    if (!mounted) return;

    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.profileUpdatedMessage)));
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.editProfilePageTitle)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: FutureBuilder<Profile?>(
            future: _profileFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const CircularProgressIndicator();
              }

              final profile = snapshot.data;

              if (snapshot.hasError) {
                return Text(l10n.errorWithDetailsMessage('${snapshot.error}'));
              }

              if (profile == null) {
                return Text(l10n.noProfileFound);
              }

              return Column(
                spacing: AppSpacing.medium,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InitialAvatar(
                    name: profile.displayName,
                    radius: AppSizes.avatarRadiusLarge,
                  ),
                  TextField(
                    controller: _nameController,
                    style: Theme.of(context).textTheme.titleLarge,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      labelText: l10n.usernameLabel,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _save(profile),
                    child: Text(l10n.saveChangesButtonLabel),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
