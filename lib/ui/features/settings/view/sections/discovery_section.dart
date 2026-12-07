import 'package:flutter/material.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/section_divider.dart';

class DiscoverySection extends StatefulWidget {
  const DiscoverySection({super.key});

  @override
  State<DiscoverySection> createState() => _DiscoverySectionState();
}

class _DiscoverySectionState extends State<DiscoverySection> {
  bool _localDiscovery = true;
  bool _externalDiscovery = false;

  void _setLocalDiscovery(bool value) {
    setState(() => _localDiscovery = value);
  }

  void _setExternalDiscovery(bool value) {
    setState(() => _externalDiscovery = value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SectionCard(
      title: l10n.discoverySectionTitle,
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.wifi_tethering),
          title: Text(l10n.localDiscoveryTitle),
          subtitle: Text(l10n.localDiscoverySubtitle),
          value: _localDiscovery,
          onChanged: _setLocalDiscovery,
        ),
        const SectionDivider(),
        SwitchListTile(
          secondary: const Icon(Icons.public),
          title: Text(l10n.externalDiscoveryTitle),
          subtitle: Text(l10n.externalDiscoverySubtitle),
          value: _externalDiscovery,
          onChanged: _setExternalDiscovery,
        ),
      ],
    );
  }
}
