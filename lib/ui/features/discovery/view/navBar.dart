import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'discovery.dart';
import 'home.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  //@override
  //State<Discovery> createSate() => _Discovery();
  @override
  State<StatefulWidget> createState() => _NavBar();
}

class _NavBar extends State<NavBar>{

  final List<Widget> pages = [
    const Home(),
    const Discovery(),
  ];

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        onTap: (value) {
          setState((){
            currentPage = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
                Icons.home_rounded
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
                Icons.wifi_find
            ),
            label: "Discovery",
          )
        ],
      ),
    );
  }
}
