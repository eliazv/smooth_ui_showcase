import 'package:flutter/material.dart';
import 'charts_showcase.dart';
import 'infinite_tab_bar_showcase.dart';
import 'paywall_showcase.dart';
import 'bottom_sheet_showcase.dart';
import 'onboarding_showcase.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.onThemeModeChanged,
    this.currentThemeMode = ThemeMode.system,
  });

  final void Function(ThemeMode)? onThemeModeChanged;
  final ThemeMode currentThemeMode;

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
    (title: 'Onboarding', screen: const OnboardingShowcase()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('smooth_ui Showcase'),
        elevation: 0,
        actions: [
          PopupMenuButton<ThemeMode>(
            onSelected: widget.onThemeModeChanged,
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: ThemeMode.system,
                child: Text('System'),
              ),
              const PopupMenuItem(value: ThemeMode.light, child: Text('Light')),
              const PopupMenuItem(value: ThemeMode.dark, child: Text('Dark')),
            ],
            icon: Icon(
              widget.currentThemeMode == ThemeMode.system
                  ? Icons.brightness_auto
                  : widget.currentThemeMode == ThemeMode.light
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
      case 4:
        return const Icon(Icons.rocket_launch_rounded);
      default:
        return const Icon(Icons.extension);
    }
  }
}
