import 'package:antenna/data/repositories/contacts_repository.dart';
import 'package:antenna/data/repositories/conversation_repository.dart';
import 'package:antenna/data/repositories/discovery_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/discovery/view/discovery.dart';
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
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        onTap: (value) => setState(() => currentPage = value),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wifi_find),
            label: "Discovery",
          ),
        ],
      ),
    );
  }
}
