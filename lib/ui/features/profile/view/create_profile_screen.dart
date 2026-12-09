import 'package:flutter/material.dart';

import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/page_body.dart';
import '../../../../utils/widgets/soft_input_decoration.dart';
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
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.createProfilePageTitle)),
      body: PageBody(
        child: Padding(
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
                    decoration: softInputDecoration(
                      context,
                      hint: l10n.displayNameLabel,
                      icon: Icons.person_outline,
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
      ),
    );
  }
}
