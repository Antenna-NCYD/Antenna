
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/profile.dart';
import '../view_models/edit_profile_vm.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({
    super.key,
    required this.editProfileViewModel,
  });

  final EditProfileViewModel editProfileViewModel;

  @override
  State<EditProfile> createState() => _EditProfile();
}


class _EditProfile extends State<EditProfile> {
  late Future<Profile?> _profileFuture;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController();
    _profileFuture = context.read<ProfileRepository>().getProfile();
  }

  Future<void> _saveChanges(Profile profile, String newDisplayName) async {
    final newName = _controller.text.trim();

    if (newName.isEmpty) return;

    await widget.editProfileViewModel.updateProfileName(profile, newDisplayName);
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Profile updated')),
    );

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    widget.editProfileViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.titleLarge;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit your profile'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FutureBuilder<Profile?>(
            future: _profileFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text('Error: ${snapshot.error}'),
                );
              }

              final profile = snapshot.data;

              if (profile == null) {
                return const Center(
                  child: Text('No profile found.'),
                );
              }

              if (_controller.text.isEmpty) {
                _controller.text = profile.displayName;
              }

              return Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CircleAvatar(
                    radius: 58,
                    child: Text(
                      profile.displayName.isEmpty
                        ? '?'
                        : profile.displayName.characters.first.toUpperCase(),
                    )
                  ),
                  TextField(
                    controller: _controller,
                    style: textStyle,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _saveChanges(profile, _controller.text),
                    child: const Text('Save changes'),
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
