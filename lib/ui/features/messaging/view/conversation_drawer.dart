import 'package:flutter/material.dart';

import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_colors.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/themes/app_text_styles.dart';
import '../../../core/themes/surface_colors.dart';
import '../../../core/widgets/default_avatar.dart';
import '../view_models/messages_view_model.dart';
import '../../../../utils/widgets/leave_conversation_dialog.dart';

class ConversationDrawer extends StatelessWidget {
  const ConversationDrawer({
    super.key,
    required this.viewModel,
    required this.onLeave,
    this.onAddPeople,
  });

  final MessagesViewModel viewModel;
  final VoidCallback onLeave;
  final VoidCallback? onAddPeople;

  void _closeThen(BuildContext context, VoidCallback action) {
    Navigator.pop(context);
    action();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            Container(
              color: context.softSurface,
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Column(
                spacing: AppSpacing.compact,
                children: [
                  DefaultAvatar(
                    name: viewModel.conversationName,
                    id: viewModel.conversation.destinationId,
                    radius: AppSizes.avatarLarge,
                  ),
                  Text(
                    viewModel.conversationName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            if (onAddPeople case final addPeople?)
              ListTile(
                leading: const Icon(Icons.person_add_outlined),
                title: Text(l10n.addPeople),
                onTap: () => _closeThen(context, addPeople),
              ),
            ListTile(
              leading: const Icon(
                Icons.logout_outlined,
                color: AppColors.destructive,
              ),
              title: Text(
                leaveActionLabel(l10n, viewModel.conversation),
                style: AppTextStyles.destructive,
              ),
              onTap: () => _closeThen(context, onLeave),
            ),
          ],
        ),
      ),
    );
  }
}
