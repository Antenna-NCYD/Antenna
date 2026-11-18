import 'package:antenna/l10n/app_localizations.dart';
import 'package:antenna/ui/features/discovery/view/discovery.dart';
import 'package:antenna/ui/features/settings/view/settings.dart';
import 'package:antenna/data/repositories/contacts_repository.dart';
import 'package:antenna/data/repositories/conversation_repository.dart';
import 'package:antenna/data/repositories/discovery_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/discovery/view_models/discovery_vm.dart';
import '../../features/home/view/home.dart';
import '../../features/home/view_models/conversations_vm.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<StatefulWidget> createState() => _NavBar();
}

class _NavBar extends State<NavBar> {
  late final List<Widget> pages;

  late final DiscoveryViewModel _discoveryViewModel;
  late final ConversationsViewModel _conversationsViewModel;

  int currentPage = 0;

  @override
  void dispose() {
    _discoveryViewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final conversationRepository = context.read<ConversationRepository>();
    final contactsRepository = context.read<ContactsRepository>();

    _discoveryViewModel = DiscoveryViewModel(
      context.read<DiscoveryRepository>(),
      conversationRepository,
      contactsRepository,
    );
    _conversationsViewModel = ConversationsViewModel(
      conversationRepository,
      contactsRepository,
    );

    pages = [
      Home(conversationsViewModel: _conversationsViewModel),
      Discovery(discoveryViewModel: _discoveryViewModel),
      const Settings(),
    ];
  }

  void _selectPage(int value) {
    setState(() {
      currentPage = value;
    });
  }

  Widget _buildSideMenu(List<({IconData icon, String label})> destinations) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surfaceContainerLow,
      child: SizedBox(
        width: 220,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              for (int i = 0; i < destinations.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: ListTile(
                    leading: Icon(destinations[i].icon),
                    title: Text(destinations[i].label),
                    selected: currentPage == i,
                    selectedTileColor: colors.secondaryContainer,
                    selectedColor: colors.onSecondaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onTap: () => _selectPage(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 600;
    final l10n = AppLocalizations.of(context);

    final List<({IconData icon, String label})> destinations = [
      (icon: Icons.home_rounded, label: l10n.navigationHomeLabel),
      (icon: Icons.wifi_find, label: l10n.navigationDiscoveryLabel),
      (icon: Icons.settings_rounded, label: l10n.navigationSettingsLabel),
    ];

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            _buildSideMenu(destinations),
            Expanded(child: pages[currentPage]),
          ],
        ),
      );
    }
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        onTap: _selectPage,
        items: [
          for (final d in destinations)
            BottomNavigationBarItem(icon: Icon(d.icon), label: d.label),
        ],
      ),
    );
  }
}
