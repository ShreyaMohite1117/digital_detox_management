import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class UsagePieChartScreen extends StatelessWidget {
  final Map<String, int> usageData;

  const UsagePieChartScreen({
    super.key,
    required this.usageData,
  });

  String _formatTime(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return "${m}m";
    return "${h}h ${m}m";
  }

  @override
  Widget build(BuildContext context) {
    final totalMinutes =
    usageData.values.fold(0, (a, b) => a + b);

    return Scaffold(
      appBar: AppBar(title: const Text("Usage Pie Chart")),
      body: Column(
        children: [
          const SizedBox(height: 20),

          Expanded(
            child: PieChart(
              PieChartData(
                centerSpaceRadius: 60,
                sectionsSpace: 2,
                sections: _buildSections(),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Total Usage: ${_formatTime(totalMinutes)}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildSections() {
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
    ];

    int index = 0;

    return usageData.entries.map((e) {
      final section = PieChartSectionData(
        value: e.value.toDouble(),
        color: colors[index % colors.length],
        radius: 40,
        title:
        "${_formatTime(e.value)}",
        titleStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
      index++;
      return section;
    }).toList();
  }
}