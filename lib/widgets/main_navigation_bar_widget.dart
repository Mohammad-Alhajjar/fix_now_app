import 'package:flutter/material.dart';

import '../views/home_view.dart';
import '../views/profile_view.dart';

class MainNavigationBarWidget extends StatefulWidget {
  const MainNavigationBarWidget({super.key});

  @override
  State<MainNavigationBarWidget> createState() =>
      _MainNavigationBarWidgetState();
}

class _MainNavigationBarWidgetState extends State<MainNavigationBarWidget> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F8),
      appBar: AppBar(
        backgroundColor: const Color(0xffF9F9F8),
        centerTitle: _selectedIndex == 1,
        leading: _selectedIndex == 0
            ? const Icon(Icons.person, size: 30, color: Color(0xff006065))
            : null,
        title: _selectedIndex == 0
            ? const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FixNow',
                    style: TextStyle(
                      color: Color(0xff006065),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Alex',
                    style: TextStyle(fontSize: 14, color: Color(0xff3E4949)),
                  ),
                ],
              )
            : const Text(
                'FixNow',
                style: TextStyle(
                  color: Color(0xff006065),
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
      body: _selectedIndex == 0 ? const HomeView() : const ProfileView(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xffF9F9F8),
        indicatorColor: Colors.transparent,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xff006065)),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: Color(0xff006065)),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
