import 'package:flutter/material.dart';

import '../../../../utils/date_time_extensions.dart';
import '../../../extension/date_formatting.dart';
import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_spacing.dart';

class DateSeparator extends StatelessWidget {
  const DateSeparator({super.key, required this.date});

  final DateTime date;

  String _label(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();

    if (date.isSameDayAs(now)) return l10n.dateToday;
    if (date.isSameDayAs(now.subtract(const Duration(days: 1)))) {
      return l10n.dateYesterday;
    }
    return context.formatMediumDate(date);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.compact),
      child: Center(
        child: Text(
          _label(context),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
