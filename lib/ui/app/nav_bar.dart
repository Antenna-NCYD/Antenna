import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/contacts_repository.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../data/repositories/discovery_repository.dart';
import '../../l10n/app_localizations.dart';
import '../core/themes/app_sizes.dart';
import '../core/themes/app_spacing.dart';
import '../features/discovery/view/discovery_screen.dart';
import '../features/discovery/view_models/discovery_view_model.dart';
import '../features/home/view/home_screen.dart';
import '../features/home/view_models/conversations_view_model.dart';
import '../features/settings/view/settings_screen.dart';

typedef NavDestination = ({IconData icon, String label});

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  static const int initialPage = 0;

  late final DiscoveryViewModel _discoveryViewModel;
  late final ConversationsViewModel _conversationsViewModel;
  late final List<Widget> _pages;

  int _currentPage = initialPage;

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

    _pages = [
      HomeScreen(viewModel: _conversationsViewModel),
      DiscoveryScreen(viewModel: _discoveryViewModel),
      const SettingsScreen(),
    ];
  }

  @override
  void dispose() {
    _discoveryViewModel.dispose();
    _conversationsViewModel.dispose();
    super.dispose();
  }

  void _selectPage(int index) {
    setState(() => _currentPage = index);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isWide =
        MediaQuery.sizeOf(context).width >= AppLayout.wideScreenMinWidth;

    final destinations = <NavDestination>[
      (icon: Icons.home_rounded, label: l10n.navigationHomeLabel),
      (icon: Icons.wifi_find, label: l10n.navigationDiscoveryLabel),
      (icon: Icons.settings_rounded, label: l10n.navigationSettingsLabel),
    ];

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            _SideMenu(
              destinations: destinations,
              currentPage: _currentPage,
              onSelected: _selectPage,
            ),
            Expanded(child: _pages[_currentPage]),
          ],
        ),
      );
    }

    return Scaffold(
      body: _pages[_currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentPage,
        onTap: _selectPage,
        items: [
          for (final destination in destinations)
            BottomNavigationBarItem(
              icon: Icon(destination.icon),
              label: destination.label,
            ),
        ],
      ),
    );
  }
}

class _SideMenu extends StatelessWidget {
  const _SideMenu({
    required this.destinations,
    required this.currentPage,
    required this.onSelected,
  });

  final List<NavDestination> destinations;
  final int currentPage;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surfaceContainerLow,
      child: SizedBox(
        width: AppLayout.sideMenuWidth,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.compact),
          child: Column(
            spacing: AppSpacing.extraSmall,
            children: [
              for (var i = 0; i < destinations.length; i++)
                ListTile(
                  leading: Icon(destinations[i].icon),
                  title: Text(destinations[i].label),
                  selected: currentPage == i,
                  selectedTileColor: colors.secondaryContainer,
                  selectedColor: colors.onSecondaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.cornerRadius),
                  ),
                  onTap: () => onSelected(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
