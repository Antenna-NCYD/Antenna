import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../domain/models/profile.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../core/themes/app_spacing.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/section_divider.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({
    super.key,
    required this.profileFuture,
    required this.onEditProfile,
  });

  final Future<Profile?> profileFuture;
  final VoidCallback onEditProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FutureBuilder<Profile?>(
      future: profileFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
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
              leading: InitialAvatar(name: profile.displayName),
              title: Text(l10n.usernameLabel),
              subtitle: Text(profile.displayName),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: onEditProfile,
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

  static const int peerIdMaxLines = 1;

  final String peerId;

  Future<void> _copyPeerId(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    await Clipboard.setData(ClipboardData(text: peerId));

    messenger.showSnackBar(SnackBar(content: Text(l10n.peerIdCopiedMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListTile(
      leading: const Icon(Icons.badge_outlined),
      title: Text(l10n.peerIdLabel),
      subtitle: Text(
        peerId,
        maxLines: peerIdMaxLines,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: IconButton(
        icon: const Icon(Icons.copy),
        tooltip: l10n.copyPeerIdTooltip,
        onPressed: () => _copyPeerId(context),
      ),
    );
  }
}
