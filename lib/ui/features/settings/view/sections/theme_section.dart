import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../core/themes/theme_modifier.dart';
import '../../../../core/widgets/section_card.dart';

class ThemeSection extends StatelessWidget {
  const ThemeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final themeNotifier = context.watch<ThemeNotifier>();

    return SectionCard(
      title: l10n.colorThemeSectionTitle,
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.nightlight_outlined),
          title: Text(l10n.darkModeTitle),
          value: themeNotifier.isDarkMode,
          onChanged: themeNotifier.setDarkMode,
        ),
      ],
    );
  }
}
