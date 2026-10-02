import 'package:flutter/material.dart';

import '../../../core/ui/nav_bar.dart';
import '../view_models/create_profile_vm.dart';

class CreateProfile extends StatefulWidget {
  const CreateProfile({super.key, required this.createProfileViewModel});

  final CreateProfileViewModel createProfileViewModel;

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
    if (!created || !mounted) return;

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (context) => const NavBar()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create your profile')),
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
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Display name',
                  ),
                  enabled: !viewModel.isSaving,
                  onSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: viewModel.isSaving ? null : _submit,
                  child: const Text('Create profile'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
