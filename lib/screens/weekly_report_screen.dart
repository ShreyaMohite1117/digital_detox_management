import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/daily_usage_store.dart';

class WeeklyReportScreen extends StatefulWidget {
  const WeeklyReportScreen({super.key});

  @override
  State<WeeklyReportScreen> createState() => _WeeklyReportScreenState();
}

class _WeeklyReportScreenState extends State<WeeklyReportScreen> {
  List<int> usage = [];
  bool loading = true;

  final days = const ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    usage = await DailyUsageStore.getLast7DaysTotals();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final maxY =
    (usage.reduce((a, b) => a > b ? a : b) + 10).toDouble();

    return Scaffold(
      appBar: AppBar(title: const Text("Weekly Usage Report")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 📊 BAR GRAPH
            SizedBox(
              height: 260,
              child: BarChart(
                BarChartData(
                  maxY: maxY,
                  gridData: FlGridData(show: true),
                  borderData: FlBorderData(show: false),

                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: true)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          return Text(days[value.toInt()]);
                        },
                      ),
                    ),
                  ),

                  barGroups: List.generate(7, (i) {
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: usage[i].toDouble(),
                          width: 18,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 📋 DAY LIST
            Expanded(
              child: ListView.builder(
                itemCount: 7,
                itemBuilder: (_, i) {
                  return ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: Text(days[i]),
                    trailing: Text("${usage[i]} min"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}