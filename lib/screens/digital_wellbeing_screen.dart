import 'package:flutter/material.dart';
import 'package:usage_stats/usage_stats.dart';
import "package:intl/intl.dart";

class DigitalWellbeingScreen extends StatefulWidget {
  const DigitalWellbeingScreen({super.key});

  @override
  State<DigitalWellbeingScreen> createState() =>
      _DigitalWellbeingScreenState();
}

class _DigitalWellbeingScreenState extends State<DigitalWellbeingScreen> {
  List<UsageInfo> usageList = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadUsage();
  }

  Future<void> _loadUsage() async {
    bool permission =
        await UsageStats.checkUsagePermission() ?? false;

    if (!permission) {
      await UsageStats.grantUsagePermission();
      return;
    }

    DateTime end = DateTime.now();
    DateTime start =
    DateTime(end.year, end.month, end.day);

    List<UsageInfo> stats =
    await UsageStats.queryUsageStats(start, end);

    stats.removeWhere(
            (e) => e.totalTimeInForeground == null);

    stats.sort((a, b) =>
        int.parse(b.totalTimeInForeground!)
            .compareTo(int.parse(a.totalTimeInForeground!)));

    setState(() {
      usageList = stats;
      loading = false;
    });
  }

  String _formatTime(String millis) {
    final int ms = int.parse(millis);
    final Duration d = Duration(milliseconds: ms);
    final int h = d.inHours;
    final int m = d.inMinutes.remainder(60);
    return h > 0 ? "${h}h ${m}m" : "${m}m";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Digital Wellbeing"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: usageList.length,
        itemBuilder: (context, index) {
          final app = usageList[index];

          return ListTile(
            leading: const Icon(Icons.apps),
            title: Text(app.packageName ?? "Unknown"),
            trailing: Text(
              _formatTime(app.totalTimeInForeground!),
              style: const TextStyle(
                  fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
    );
  }
}