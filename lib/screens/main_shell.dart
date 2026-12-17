import 'package:flutter/material.dart';

import '../models/attire.dart';
import '../state/app_state.dart';
import 'bookings_screen.dart';
import 'catalog_screen.dart';
import 'ceremony_guide_screen.dart';
import 'home_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _i = 0;
  final _category = ValueNotifier<AttireCategory?>(null);

  @override
  void dispose() {
    _category.dispose();
    super.dispose();
  }

  void _go(int i) => setState(() => _i = i);

  void _openCatalog(AttireCategory? c) {
    _category.value = c;
    _go(1);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onCatalog: _openCatalog, onCeremonies: () => _go(2)),
      CatalogScreen(category: _category),
      const CeremonyGuideScreen(),
      const BookingsScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _i, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _i,
        onDestinationSelected: _go,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: context.tr('Home', 'ទំព័រដើម'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.checkroom_outlined),
            selectedIcon: const Icon(Icons.checkroom),
            label: context.tr('Catalog', 'កាតាឡុក'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_stories_outlined),
            selectedIcon: const Icon(Icons.auto_stories),
            label: context.tr('Ceremonies', 'ពិធីការ'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.event_outlined),
            selectedIcon: const Icon(Icons.event),
            label: context.tr('Bookings', 'ការកក់'),
          ),
        ],
      ),
    );
  }
}
