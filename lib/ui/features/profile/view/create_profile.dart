import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../view_models/create_profile_vm.dart';

class CreateProfile extends StatefulWidget {
  const CreateProfile({
    super.key,
    required this.createProfileViewModel,
    required this.onProfileCreated,
  });

  final CreateProfileViewModel createProfileViewModel;
  final VoidCallback onProfileCreated;

  @override
  State<CreateProfile> createState() => _CreateProfile();
}

class _CreateProfile extends State<CreateProfile> {
  final TextEditingController _displayNameController = TextEditingController();

  @override
  void dispose() {
    _displayNameController.dispose();
    widget.createProfileViewModel.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final created = await widget.createProfileViewModel.createProfile(
      _displayNameController.text,
    );
    if (created) widget.onProfileCreated();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.createProfilePageTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListenableBuilder(
          listenable: widget.createProfileViewModel,
          builder: (context, _) {
            final viewModel = widget.createProfileViewModel;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _displayNameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: l10n.displayNameLabel,
                  ),
                  enabled: !viewModel.isSaving,
                  onSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: viewModel.isSaving ? null : _submit,
                  child: Text(l10n.createProfileButtonLabel),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
