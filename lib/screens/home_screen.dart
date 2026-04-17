import 'package:flutter/material.dart';
import 'charts_showcase.dart';
import 'infinite_tab_bar_showcase.dart';
import 'paywall_showcase.dart';
import 'bottom_sheet_showcase.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<({String title, Widget screen})> screens = [
    (title: 'Charts', screen: const ChartsShowcase()),
    (title: 'Infinite Tab Bar', screen: const InfiniteTabBarShowcase()),
    (title: 'Paywall', screen: const PaywallShowcase()),
    (title: 'Bottom Sheet', screen: const BottomSheetShowcase()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('smooth_ui Showcase'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Text(
                screens[_selectedIndex].title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
        ],
      ),
      body: screens[_selectedIndex].screen,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: [
          for (final (index, screen) in screens.indexed)
            NavigationDestination(icon: _getIcon(index), label: screen.title),
        ],
      ),
    );
  }

  Widget _getIcon(int index) {
    switch (index) {
      case 0:
        return const Icon(Icons.pie_chart);
      case 1:
        return const Icon(Icons.view_agenda);
      case 2:
        return const Icon(Icons.card_giftcard);
      case 3:
        return const Icon(Icons.dashboard);
      default:
        return const Icon(Icons.extension);
    }
  }
}
