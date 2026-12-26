import 'package:flutter/material.dart';

import '../state/enquiry_model.dart';
import '../theme/app_colors.dart';
import 'catalog_screen.dart';
import 'enquire_screen.dart';
import 'home_screen.dart';
import 'services_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  final _catalogKey = GlobalKey<CatalogScreenState>();

  void _openCategory(String category) {
    _catalogKey.currentState?.selectCategory(category);
    setState(() => _index = 1);
  }

  @override
  Widget build(BuildContext context) {
    final enquiry = EnquiryScope.of(context);
    final pages = [
      HomeScreen(
        onBrowse: () => setState(() => _index = 1),
        onOpenCategory: _openCategory,
      ),
      CatalogScreen(key: _catalogKey),
      const ServicesScreen(),
      const EnquireScreen(),
    ];

    final destinations = [
      const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
      const NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view_rounded), label: 'Range'),
      const NavigationDestination(icon: Icon(Icons.handyman_outlined), selectedIcon: Icon(Icons.handyman), label: 'Services'),
      NavigationDestination(
        icon: Badge(
          isLabelVisible: enquiry.items.isNotEmpty,
          label: Text('${enquiry.items.length}'),
          child: const Icon(Icons.forum_outlined),
        ),
        selectedIcon: Badge(
          isLabelVisible: enquiry.items.isNotEmpty,
          label: Text('${enquiry.items.length}'),
          child: const Icon(Icons.forum),
        ),
        label: 'Enquire',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;
        final body = IndexedStack(index: _index, children: pages);
        if (!wide) {
          return Scaffold(
            body: SafeArea(child: body),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _index,
              destinations: destinations,
              onDestinationSelected: (index) => setState(() => _index = index),
            ),
          );
        }

        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                NavigationRail(
                  selectedIndex: _index,
                  backgroundColor: AppColors.paper,
                  indicatorColor: AppColors.brassSoft,
                  labelType: NavigationRailLabelType.all,
                  onDestinationSelected: (index) => setState(() => _index = index),
                  destinations: [
                    for (final destination in destinations)
                      NavigationRailDestination(
                        icon: destination.icon,
                        selectedIcon: destination.selectedIcon,
                        label: Text(destination.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1, color: AppColors.line),
                Expanded(child: body),
              ],
            ),
          ),
        );
      },
    );
  }
}
