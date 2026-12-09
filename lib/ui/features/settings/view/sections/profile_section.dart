import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../domain/models/profile.dart';
import '../../../../extension/l10n_context.dart';
import '../../../../core/themes/app_spacing.dart';
import '../../../../core/widgets/default_avatar.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/section_divider.dart';
import '../../../../core/widgets/single_line_text.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({
    super.key,
    required this.profile,
    required this.onEditProfile,
  });

  final Stream<Profile?> profile;
  final ValueChanged<Profile> onEditProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return StreamBuilder<Profile?>(
      stream: profile,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SectionCard(
            title: l10n.profileSectionTitle,
            children: const [
              Padding(
                padding: EdgeInsets.all(AppSpacing.large),
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
          );
        }

        final profile = snapshot.data;

        if (snapshot.hasError || profile == null) {
          return SectionCard(
            title: l10n.profileSectionTitle,
            children: [
              ListTile(
                leading: const Icon(Icons.error_outline),
                title: Text(l10n.profileLoadError),
              ),
            ],
          );
        }

        return SectionCard(
          title: l10n.profileSectionTitle,
          children: [
            ListTile(
              leading: DefaultAvatar(
                name: profile.displayName,
                id: profile.peerId,
              ),
              title: Text(l10n.usernameLabel),
              subtitle: Text(profile.displayName),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => onEditProfile(profile),
            ),
            const SectionDivider(),
            _PeerIdTile(peerId: profile.peerId),
          ],
        );
      },
    );
  }
}

class _PeerIdTile extends StatelessWidget {
  const _PeerIdTile({required this.peerId});

  final String peerId;

  Future<void> _copyPeerId(BuildContext context) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);

    await Clipboard.setData(ClipboardData(text: peerId));

    messenger.showSnackBar(SnackBar(content: Text(l10n.peerIdCopiedMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListTile(
      leading: const Icon(Icons.badge_outlined),
      title: Text(l10n.peerIdLabel),
      subtitle: SingleLineText(peerId),
      trailing: IconButton(
        icon: const Icon(Icons.content_copy_outlined),
        tooltip: l10n.copyPeerIdTooltip,
        onPressed: () => _copyPeerId(context),
      ),
    );
  }
}
