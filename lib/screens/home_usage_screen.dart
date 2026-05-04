import 'package:flutter/material.dart';
import 'package:usage_stats/usage_stats.dart';
import '../dashboard/app_dashboard_screen.dart';


class HomeUsageScreen extends StatefulWidget {
  const HomeUsageScreen({super.key});

  @override
  State<HomeUsageScreen> createState() => _HomeUsageScreenState();
}

class _HomeUsageScreenState extends State<HomeUsageScreen> {
  bool loading = true;
  List<UsageInfo> apps = [];

  @override
  void initState() {
    super.initState();
    loadApps();
  }

  Future<void> loadApps() async {
    final end = DateTime.now();
    final start = end.subtract(const Duration(hours: 24));

    final granted = await UsageStats.checkUsagePermission() ?? false;
    if (!granted) {
      await UsageStats.grantUsagePermission();
    }

    // ✅ CORRECT API USAGE
    final stats = await UsageStats.queryUsageStats(
      start.millisecondsSinceEpoch as DateTime,
      end.millisecondsSinceEpoch as DateTime,
    );

    setState(() {
      apps = stats
          .where((e) =>
      (int.tryParse(e.totalTimeInForeground ?? "0") ?? 0) > 0)
          .toList();
      loading = false;
    });
  }

  String formatMs(int ms) {
    final min = ms ~/ 60000;
    final h = min ~/ 60;
    final m = min % 60;
    return h == 0 ? "${m}m" : "${h}h ${m}m";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My App Usage")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : apps.isEmpty
          ? const Center(
        child: Text(
          "No usage data found.\nCheck Usage Access permission.",
          textAlign: TextAlign.center,
        ),
      )
          : ListView.builder(
        itemCount: apps.length,
        itemBuilder: (context, index) {
          final app = apps[index];
          final ms = int.tryParse(
              app.totalTimeInForeground ?? "0") ??
              0;

          return ListTile(
            leading: const Icon(Icons.apps),
            title: Text(app.packageName ?? "Unknown App"),
            subtitle: Text("Used: ${formatMs(ms)}"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AppDashboardScreen(
                    appName:
                    app.packageName ?? "App",
                    packageName:
                    app.packageName ?? "",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}