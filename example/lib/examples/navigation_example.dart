// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

/// Shows the tab bar, the bottom bar and the side menu entry point.
class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int _tabIndex = 0;
  int _bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AssistiveUITabBar(
          currentIndex: _tabIndex,
          items: [
            TabItem(label: 'Home', icon: Icons.home),
            TabItem(label: 'Settings', icon: Icons.settings),
          ],
          onChanged: (index) => setState(() => _tabIndex = index),
        ),
        const SizedBox(height: 16),
        AssistiveUIBottomBar(
          currentIndex: _bottomIndex,
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text('Home'),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.history),
              title: const Text('History'),
              selectedColor: Colors.green,
            ),
          ],
          onChanged: (index) => setState(() => _bottomIndex = index),
        ),
        const SizedBox(height: 16),
        Builder(
          builder:
              (context) => AssistiveUIButton(
                label: 'Open side menu',
                icon: Icons.menu,
                size: const Size(200, 56),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
        ),
      ],
    );
  }
}
