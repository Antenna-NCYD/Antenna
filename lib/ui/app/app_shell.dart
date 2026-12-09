import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/contacts_repository.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../data/repositories/discovery_repository.dart';
import '../../data/repositories/messages_repository.dart';
import '../../data/service/network_service.dart';
import '../extension/l10n_context.dart';
import '../core/widgets/app_navigation.dart';
import '../features/discovery/view/discovery_screen.dart';
import '../features/discovery/view_models/discovery_view_model.dart';
import '../features/home/view/home_screen.dart';
import '../features/home/view_models/conversations_view_model.dart';
import '../features/settings/view/settings_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final DiscoveryViewModel _discoveryViewModel;
  late final ConversationsViewModel _conversationsViewModel;
  late final List<Widget> _pages;

  int _currentPage = 0;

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
      context.read<MessagesRepository>(),
      context.read<NetworkService>().localPeerId,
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = IndexedStack(index: _currentPage, children: _pages);
    void selectPage(int index) => setState(() => _currentPage = index);

    return AppNavigation(
      selectedIndex: _currentPage,
      onSelected: selectPage,
      body: pages,
      tabs: [
        NavTab(
          icon: _MessagesIcon(viewModel: _conversationsViewModel),
          label: l10n.navigationHomeLabel,
        ),
        NavTab(
          icon: const Icon(Icons.explore_outlined),
          label: l10n.navigationDiscoveryLabel,
        ),
        NavTab(
          icon: const Icon(Icons.settings_outlined),
          label: l10n.navigationSettingsLabel,
          pinnedToBottom: true,
        ),
      ],
    );
  }
}

class _MessagesIcon extends StatelessWidget {
  const _MessagesIcon({required this.viewModel});

  final ConversationsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: viewModel.totalUnread,
      builder: (context, snapshot) {
        final unread = snapshot.data ?? 0;

        return Badge.count(
          count: unread,
          isLabelVisible: unread > 0,
          child: const Icon(Icons.chat_bubble_outline),
        );
      },
    );
  }
}
