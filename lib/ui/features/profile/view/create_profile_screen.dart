import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_spacing.dart';
import '../view_models/create_profile_view_model.dart';

class CreateProfileScreen extends StatefulWidget {
  const CreateProfileScreen({
    super.key,
    required this.viewModel,
    required this.onProfileCreated,
  });

  final CreateProfileViewModel viewModel;
  final VoidCallback onProfileCreated;

  @override
  State<CreateProfileScreen> createState() => _CreateProfileScreenState();
}

class _CreateProfileScreenState extends State<CreateProfileScreen> {
  final TextEditingController _displayNameController = TextEditingController();

  @override
  void dispose() {
    _displayNameController.dispose();
    widget.viewModel.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final created = await widget.viewModel.createProfile(
      _displayNameController.text,
    );
    if (created) widget.onProfileCreated();
  }

  void _submitFromKeyboard(String _) => _submit();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.createProfilePageTitle)),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            final isSaving = widget.viewModel.isSaving;

            return Column(
              spacing: AppSpacing.medium,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _displayNameController,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: l10n.displayNameLabel,
                  ),
                  enabled: !isSaving,
                  onSubmitted: _submitFromKeyboard,
                ),
                FilledButton(
                  onPressed: isSaving ? null : _submit,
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
