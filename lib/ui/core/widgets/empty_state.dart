import 'package:flutter/material.dart';

import '../themes/app_spacing.dart';

/// Placeholder shown in place of a list or screen with nothing to display.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.hint,
    this.icon,
    this.leading,
  });

  static const double iconSize = 56;

  final String title;
  final String? hint;
  final IconData? icon;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.small,
          children: [
            ?leading,
            if (icon != null)
              Icon(icon, size: iconSize, color: theme.colorScheme.outline),
            Text(title, style: theme.textTheme.titleMedium),
            if (hint != null)
              Text(
                hint!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
