import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/ui/features/settings/view/settings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/contacts_repository.dart';
import '../../../data/repositories/discovery_repository.dart';
import '../../features/discovery/view/discovery.dart';
import '../../features/discovery/view_models/discovery_vm.dart';
import '../../features/home/view/home.dart';
import '../../features/home/view_models/contacts_vm.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<StatefulWidget> createState() => _NavBar();
}

class _NavBar extends State<NavBar> {
  late final List<Widget> pages;

  late final DiscoveryViewModel _discoveryRepository;
  late final ContactsViewModel _contactsViewModel;

  int currentPage = 0;

  @override
  void dispose() {
    _discoveryRepository.dispose();
    _contactsViewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _discoveryRepository = DiscoveryViewModel(
      context.read<DiscoveryRepository>(),
      context.read<GroupRepository>(),
    );
    _contactsViewModel = ContactsViewModel(
      context.read<ContactsRepository>(),
      context.read<GroupRepository>(),
    );

    pages = [
      Home(contactsViewModel: _contactsViewModel),
      Discovery(discoveryViewModel: _discoveryRepository),
      const Settings(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wifi_find),
            label: "Discovery",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_rounded),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
