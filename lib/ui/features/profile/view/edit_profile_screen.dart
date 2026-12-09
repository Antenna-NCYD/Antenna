import 'package:flutter/material.dart';

import '../../../../domain/models/profile.dart';
import '../../../core/l10n_context.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/initial_avatar.dart';
import '../../../core/widgets/page_body.dart';
import '../../../core/widgets/soft_input_decoration.dart';
import '../view_models/edit_profile_view_model.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({
    super.key,
    required this.viewModel,
    required this.profile,
  });

  final EditProfileViewModel viewModel;
  final Profile profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.profile.displayName,
  );

  @override
  void dispose() {
    _nameController.dispose();
    widget.viewModel.dispose();
    super.dispose();
  }

  /// Leaves the screen first: the profile stream refreshes the settings.
  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.profileUpdatedMessage;
    Navigator.pop(context);

    await widget.viewModel.updateProfileName(widget.profile, name);
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.editProfilePageTitle)),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.medium),
          children: [
            Center(
              child: ListenableBuilder(
                listenable: _nameController,
                builder: (context, _) => InitialAvatar(
                  name: _nameController.text,
                  id: widget.profile.peerId,
                  radius: AppSizes.avatarExtraLarge,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            TextField(
              controller: _nameController,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _save(),
              decoration: softInputDecoration(
                context,
                hint: l10n.usernameLabel,
                icon: Icons.person_outline,
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            ListenableBuilder(
              listenable: _nameController,
              builder: (context, _) {
                final name = _nameController.text.trim();
                final changed =
                    name.isNotEmpty && name != widget.profile.displayName;

                return FilledButton(
                  onPressed: changed ? _save : null,
                  child: Text(l10n.saveChangesButtonLabel),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
