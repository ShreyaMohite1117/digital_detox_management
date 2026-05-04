import 'package:device_apps/device_apps.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/usage_report_service.dart';

class UsageReportScreen extends StatefulWidget {
  const UsageReportScreen({super.key});

  @override
  State<UsageReportScreen> createState() => _UsageReportScreenState();
}

class _UsageReportScreenState extends State<UsageReportScreen> {
  List<Map<String, dynamic>> apps = [];
  bool loading = true;

  String selected = "today";

  final List<Color> chartColors = [
    Colors.blue,
    Colors.red,
    Colors.orange,
    Colors.green,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.indigo,
  ];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// LOAD DATA
  Future<void> loadData() async {
    setState(() {
      loading = true;
    });

    final data = await UsageReportService.getUsage(selected);

    apps = data.where((app) {
      final usage = (app["usageTime"] ?? 0) as int;
      return usage > 0;
    }).toList();

    setState(() {
      loading = false;
    });
  }

  /// CLEAN PACKAGE NAME
  String cleanName(String name) {
    if (name.contains(".")) {
      return name.split(".").last;
    }

    return name;
  }

  /// FORMAT TIME
  String formatTime(int millis) {
    int seconds = millis ~/ 1000;
    int minutes = seconds ~/ 60;
    int hours = minutes ~/ 60;

    minutes = minutes % 60;

    return "$hours h $minutes m";
  }

  /// FORMAT DATE
  String formatDate(int time) {
    final date = DateTime.fromMillisecondsSinceEpoch(time);

    return "${date.day}/${date.month} ${date.hour}:${date.minute}";
  }

  /// CHANGE FILTER
  void changeType(String type) {
    setState(() {
      selected = type;
    });

    loadData();
  }

  /// SHOW APP DETAILS
  void showAppDetails(Map<String, dynamic> app) {
    final usage = (app["usageTime"] as num).toInt();
    final lastUsed = (app["lastUsed"] as num).toInt();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          title: Text(cleanName(app["appName"] ?? "App")),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Usage Time: ${formatTime(usage)}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 10),

              Text(
                "Last Used: ${formatDate(lastUsed)}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 10),

              Text(
                "Package: ${app["packageName"] ?? ""}",
                style: const TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 10),

              Text(
                "Report Type: $selected",
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }

  /// BUILD ICON FOR PIE CHART
  Widget buildIconBadge(String packageName) {
    return FutureBuilder<Application?>(
      future: DeviceApps.getApp(packageName, true),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.hasData) {
          final app = snapshot.data;

          if (app is ApplicationWithIcon) {
            return Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.memory(app.icon, width: 18, height: 18),
            );
          }
        }

        return const SizedBox();
      },
    );
  }

  /// PIE CHART DATA
  List<PieChartSectionData> buildChart() {
    if (apps.isEmpty) return [];

    int total = 0;

    for (var app in apps) {
      total += (app["usageTime"] as num).toInt();
    }

    List<PieChartSectionData> sections = [];

    for (int i = 0; i < apps.length && i < 8; i++) {
      final app = apps[i];
      final usage = (app["usageTime"] as num).toInt();

      final percent = (usage / total) * 100;

      sections.add(
        PieChartSectionData(
          color: chartColors[i % chartColors.length],

          value: percent,

          title: "${percent.toStringAsFixed(1)}%",

          radius: 60,

          badgeWidget: buildIconBadge(app["packageName"] ?? ""),

          badgePositionPercentageOffset: 1.15,

          titleStyle: const TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return sections;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Usage Report"),

        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),

            onSelected: changeType,

            itemBuilder: (context) => const [
              PopupMenuItem(value: "today", child: Text("Today")),

              PopupMenuItem(value: "day", child: Text("Days")),

              PopupMenuItem(value: "week", child: Text("Weeks")),

              PopupMenuItem(value: "month", child: Text("Months")),

              PopupMenuItem(value: "year", child: Text("Years")),
            ],
          ),
        ],
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : apps.isEmpty
          ? const Center(
              child: Text("No apps used today", style: TextStyle(fontSize: 16)),
            )
          : RefreshIndicator(
              onRefresh: loadData,

              child: ListView(
                children: [
                  const SizedBox(height: 10),

                  /// PIE CHART
                  SizedBox(
                    height: 260,
                    child: PieChart(
                      PieChartData(
                        sections: buildChart(),

                        centerSpaceRadius: 55,

                        sectionsSpace: 3,

                        startDegreeOffset: -90,

                        pieTouchData: PieTouchData(
                          touchCallback: (event, response) {},
                        ),
                      ),

                      swapAnimationDuration: const Duration(milliseconds: 900),

                      swapAnimationCurve: Curves.easeInOut,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Center(
                    child: Text(
                      "App Usage Distribution",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// APP LIST
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    itemCount: apps.length,

                    itemBuilder: (_, i) {
                      final app = apps[i];

                      final usage = (app["usageTime"] as num).toInt();

                      final lastUsed = (app["lastUsed"] as num).toInt();

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),

                        child: ListTile(
                          onTap: () {
                            showAppDetails(app);
                          },

                          leading: FutureBuilder<Application?>(
                            future: DeviceApps.getApp(
                              app["packageName"] ?? "",
                              true,
                            ),

                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                      ConnectionState.done &&
                                  snapshot.hasData) {
                                final application = snapshot.data;

                                if (application is ApplicationWithIcon) {
                                  return Image.memory(
                                    application.icon,
                                    width: 35,
                                    height: 35,
                                  );
                                }
                              }

                              return const Icon(Icons.apps, size: 35);
                            },
                          ),

                          title: Text(
                            cleanName(app["appName"] ?? "Unknown App"),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),

                              Text("Used: ${formatTime(usage)}"),

                              Text("Last used: ${formatDate(lastUsed)}"),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
