import 'package:flutter/material.dart';
import 'package:smooth_infinite_tab_bar/smooth_infinite_tab_bar.dart';

class InfiniteTabBarShowcase extends StatefulWidget {
  const InfiniteTabBarShowcase({super.key});

  @override
  State<InfiniteTabBarShowcase> createState() => _InfiniteTabBarShowcaseState();
}

class _InfiniteTabBarShowcaseState extends State<InfiniteTabBarShowcase> {
  int _selectedMonth = 0;
  int _selectedWeek = 0;

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Infinite Tab Bar',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          Text(
            'Month Selector',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          InfiniteTabBar(
            selectedIndex: _selectedMonth,
            labelBuilder: (i) {
              final month = DateTime(2024, i % 12 + 1);
              return _months[(month.month - 1) % 12];
            },
            sublabelBuilder: (i) {
              final year = 2024 + (i ~/ 12);
              return year != 2024 ? '$year' : null;
            },
            isHighlighted: (i) => i == 0,
            onSelected: (i) => setState(() => _selectedMonth = i),
            shouldAddBottom: (i) => i <= 60,
            shouldAddTop: (i) => i >= -60,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Selected: ${_months[(_selectedMonth % 12 + 12) % 12]} (Index: $_selectedMonth)',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 48),
          Text('Week Selector', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          InfiniteTabBar(
            selectedIndex: _selectedWeek,
            labelBuilder: (i) => 'Week ${(i % 52) + 1}',
            onSelected: (i) => setState(() => _selectedWeek = i),
            shouldAddBottom: (i) => i <= 104,
            shouldAddTop: (i) => i >= -104,
            itemWidth: 90,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Selected Week: ${(_selectedWeek % 52) + 1}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
