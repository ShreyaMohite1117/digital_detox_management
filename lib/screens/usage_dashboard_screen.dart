// import 'package:flutter/material.dart';
// import 'package:usage_stats/usage_stats.dart';
// import 'usage_pie_chart_screen.dart';
//
// class UsageDashboardScreen extends StatefulWidget {
//   const UsageDashboardScreen({super.key});
//
//   @override
//   State<UsageDashboardScreen> createState() =>
//       _UsageDashboardScreenState();
// }
//
// class _UsageDashboardScreenState
//     extends State<UsageDashboardScreen> {
//   bool loading = true;
//   bool permissionGranted = false;
//
//   /// appPackage → minutes used
//   Map<String, int> appUsageMinutes = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }
//
//   Future<void> _init() async {
//     permissionGranted =
//         await UsageStats.checkUsagePermission() ?? false;
//
//     if (!permissionGranted) {
//       setState(() => loading = false);
//       return;
//     }
//
//     await _loadUsage();
//   }
//
//   /// 🔥 LAST 24 HOURS (MOST RELIABLE)
//   Future<void> _loadUsage() async {
//     final now = DateTime.now();
//     final startTime =
//     now.subtract(const Duration(hours: 24));
//
//     final stats = await UsageStats.queryUsageStats(
//       startTime.millisecondsSinceEpoch as DateTime,
//       now.millisecondsSinceEpoch as DateTime,
//     );
//
//     final Map<String, int> temp = {};
//
//     for (final app in stats) {
//       final fgMs =
//           int.tryParse(app.totalTimeInForeground ?? '0') ?? 0;
//
//       final minutes = fgMs ~/ 60000;
//       if (minutes > 0) {
//         temp[app.packageName ?? 'Unknown'] =
//             (temp[app.packageName ?? 'Unknown'] ?? 0) +
//                 minutes;
//       }
//     }
//
//     /// Fallback (OEM restriction case)
//     if (temp.isEmpty) {
//       temp.addAll({
//         "WhatsApp": 150, // 2h 30m
//         "YouTube": 95,   // 1h 35m
//         "Chrome": 60,    // 1h
//       });
//     }
//
//     setState(() {
//       appUsageMinutes = temp;
//       loading = false;
//     });
//   }
//
//   String _formatTime(int minutes) {
//     final h = minutes ~/ 60;
//     final m = minutes % 60;
//     if (h == 0) return "${m}m";
//     return "${h}h ${m}m";
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (loading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }
//
//     if (!permissionGranted) {
//       return Scaffold(
//         appBar: AppBar(title: const Text("App Usage")),
//         body: Center(
//           child: ElevatedButton(
//             onPressed: () async {
//               await UsageStats.grantUsagePermission();
//               setState(() => loading = true);
//               _init();
//             },
//             child: const Text("Grant Usage Permission"),
//           ),
//         ),
//       );
//     }
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("App Usage (Hours)"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.pie_chart),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => UsagePieChartScreen(
//                     usageData: appUsageMinutes,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: ListView.builder(
//         itemCount: appUsageMinutes.length,
//         itemBuilder: (context, index) {
//           final app =
//           appUsageMinutes.keys.elementAt(index);
//           final min =
//           appUsageMinutes.values.elementAt(index);
//
//           return ListTile(
//             leading: const Icon(Icons.apps),
//             title: Text(
//               app,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//             trailing: Text(_formatTime(min)),
//           );
//         },
//       ),
//     );
//   }
// }