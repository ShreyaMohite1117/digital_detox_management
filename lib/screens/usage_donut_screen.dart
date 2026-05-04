import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class UsageDonutScreen extends StatelessWidget {
  final Map<String, int> usageData;

  const UsageDonutScreen({
    super.key,
    required this.usageData,
  });

  @override
  Widget build(BuildContext context) {
    final totalMinutes =
    usageData.values.fold(0, (a, b) => a + b);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Digital Wellbeing"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          /// 🔵 DONUT CHART WITH CENTER TEXT
          SizedBox(
            height: 320,
            width: 320,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: -90,
                    centerSpaceRadius: 110,
                    sectionsSpace: 3,
                    sections: _buildSections(),
                  ),
                ),

                /// CENTER TEXT (LIKE DIGITAL WELLBEING)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _formatTime(totalMinutes),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Today",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// 🔹 APP LABELS (AROUND CIRCLE STYLE)
          Expanded(
            child: ListView.builder(
              itemCount: usageData.length,
              itemBuilder: (context, index) {
                final app =
                usageData.keys.elementAt(index);
                final min =
                usageData.values.elementAt(index);

                return Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 6,
                        backgroundColor:
                        _colors[index % _colors.length],
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(app)),
                      Text(_formatTime(min)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 🔧 PIE SECTIONS
  List<PieChartSectionData> _buildSections() {
    int index = 0;

    return usageData.entries.map((entry) {
      final section = PieChartSectionData(
        value: entry.value.toDouble(),
        color: _colors[index % _colors.length],
        radius: 22,
        showTitle: false,
      );
      index++;
      return section;
    }).toList();
  }

  /// ⏱ TIME FORMAT (5h 57m)
  String _formatTime(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return "${m}m";
    return "${h}h ${m}m";
  }
}

/// 🎨 DIGITAL WELLBEING–LIKE COLORS
final List<Color> _colors = [
  Colors.blue,
  Colors.red,
  Colors.orange,
  Colors.green,
  Colors.purple,
  Colors.teal,
];