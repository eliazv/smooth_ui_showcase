import 'package:flutter/material.dart';
import 'package:smooth_charts/smooth_charts.dart';

class ChartsShowcase extends StatefulWidget {
  const ChartsShowcase({super.key});

  @override
  State<ChartsShowcase> createState() => _ChartsShowcaseState();
}

class _ChartsShowcaseState extends State<ChartsShowcase> {
  String? _selectedPieId;
  int _pieReplayToken = 0;
  int _lineReplayToken = 0;

  static final _pieItems = [
    SmoothPieChartItem(
      id: 'flutter',
      value: 320,
      color: Colors.blue,
      label: 'Flutter',
      icon: const Icon(Icons.flutter_dash, size: 20),
    ),
    SmoothPieChartItem(
      id: 'dart',
      value: 850,
      color: Colors.orange,
      label: 'Dart',
      icon: const Icon(Icons.code, size: 20),
    ),
    SmoothPieChartItem(
      id: 'mobile',
      value: 180,
      color: Colors.green,
      label: 'Mobile',
      icon: const Icon(Icons.smartphone, size: 20),
    ),
  ];

  static final _lineData = [
    [
      for (int i = 0; i <= 30; i++)
        ChartPair(i.toDouble(), 100 + (i * 10).toDouble()),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Interactive Charts',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('Pie Chart', _pieReplayToken, () {
            setState(() {
              _pieReplayToken++;
              _selectedPieId = null;
            });
          }),
          const SizedBox(height: 16),
          if (_selectedPieId != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Chip(
                label: Text('Selected: $_selectedPieId'),
                onDeleted: () => setState(() => _selectedPieId = null),
              ),
            ),
          Center(
            child: SmoothPieChart(
              key: ValueKey('pie_$_pieReplayToken'),
              items: _pieItems,
              selectedId: _selectedPieId,
              onItemSelected: (id, _) => setState(() => _selectedPieId = id),
              onItemDeselected: () => setState(() => _selectedPieId = null),
            ),
          ),
          const SizedBox(height: 48),
          _buildSectionHeader('Line Chart', _lineReplayToken, () {
            setState(() => _lineReplayToken++);
          }),
          const SizedBox(height: 16),
          SmoothLineChart(
            key: ValueKey('line_$_lineReplayToken'),
            points: _lineData,
            color: Theme.of(context).colorScheme.primary,
            isCurved: true,
            yLabelFormatter: (v) => '\$${v.toStringAsFixed(0)}',
            horizontalLineAt: 400,
            keepHorizontalLineInView: true,
          ),
          const SizedBox(height: 48),
          _buildSectionHeader('Multi-line Chart', _lineReplayToken, () {
            setState(() => _lineReplayToken++);
          }),
          const SizedBox(height: 16),
          SmoothLineChart(
            key: ValueKey('multi_line_$_lineReplayToken'),
            points: [
              _lineData[0],
              [
                for (int i = 0; i <= 30; i++)
                  ChartPair(i.toDouble(), 150 + (i * 5).toDouble()),
              ],
            ],
            colors: [Colors.teal, Colors.deepOrange],
            yLabelFormatter: (v) => '\$${v.toStringAsFixed(0)}',
            showTooltipForAllLines: true,
            lineTooltipLabelBuilder: (lineIndex) =>
                lineIndex == 0 ? 'Revenue' : 'Forecast',
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, int token, VoidCallback onReplay) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        FilledButton.icon(
          onPressed: onReplay,
          icon: const Icon(Icons.replay),
          label: const Text('Replay'),
        ),
      ],
    );
  }
}
