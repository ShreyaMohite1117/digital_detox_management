// // // //
// // // // import 'dart:typed_data';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:usage_stats/usage_stats.dart';
// // // // import 'package:device_apps/device_apps.dart';
// // // //
// // // // class UsageAnalyticsScreen extends StatefulWidget {
// // // //   const UsageAnalyticsScreen({super.key});
// // // //
// // // //   @override
// // // //   State<UsageAnalyticsScreen> createState() => _UsageAnalyticsScreenState();
// // // // }
// // // //
// // // // class _UsageAnalyticsScreenState extends State<UsageAnalyticsScreen> {
// // // //
// // // //   List<UsageInfo> usageList = [];
// // // //   Map<String, ApplicationWithIcon> installedApps = {};
// // // //
// // // //   bool loading = true;
// // // //
// // // //   DateTime selectedDate = DateTime.now();
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     loadInstalledApps();
// // // //   }
// // // //
// // // //   /// LOAD INSTALLED APPS
// // // //   Future<void> loadInstalledApps() async {
// // // //
// // // //     List<Application> apps =
// // // //     await DeviceApps.getInstalledApplications(
// // // //       includeSystemApps: false,
// // // //       includeAppIcons: true,
// // // //     );
// // // //
// // // //     for (var app in apps) {
// // // //       if (app is ApplicationWithIcon) {
// // // //         installedApps[app.packageName] = app;
// // // //       }
// // // //     }
// // // //
// // // //     await loadUsageForDate(selectedDate);
// // // //   }
// // // //
// // // //   /// DATE PICKER
// // // //   Future<void> pickDate() async {
// // // //
// // // //     DateTime? picked = await showDatePicker(
// // // //       context: context,
// // // //       initialDate: selectedDate,
// // // //       firstDate: DateTime.now().subtract(const Duration(days: 30)),
// // // //       lastDate: DateTime.now(),
// // // //     );
// // // //
// // // //     if (picked != null) {
// // // //
// // // //       setState(() {
// // // //         selectedDate = picked;
// // // //       });
// // // //
// // // //       loadUsageForDate(picked);
// // // //     }
// // // //   }
// // // //
// // // //   /// LOAD USAGE FOR SELECTED DATE
// // // //   Future<void> loadUsageForDate(DateTime date) async {
// // // //
// // // //     setState(() {
// // // //       loading = true;
// // // //     });
// // // //
// // // //     DateTime startDate =
// // // //     DateTime(date.year, date.month, date.day);
// // // //
// // // //     DateTime endDate =
// // // //     startDate.add(const Duration(days: 1));
// // // //
// // // //     try {
// // // //
// // // //       List<UsageInfo> info =
// // // //       await UsageStats.queryUsageStats(startDate, endDate);
// // // //
// // // //       /// remove apps not installed
// // // //       info.removeWhere(
// // // //               (e) => !installedApps.containsKey(e.packageName));
// // // //
// // // //       /// remove apps with 0 usage
// // // //       info.removeWhere(
// // // //               (e) => int.tryParse(e.totalTimeInForeground ?? "0") == 0);
// // // //
// // // //       /// remove duplicates
// // // //       Map<String, UsageInfo> unique = {};
// // // //
// // // //       for (var app in info) {
// // // //         unique[app.packageName ?? ""] = app;
// // // //       }
// // // //
// // // //       List<UsageInfo> cleaned = unique.values.toList();
// // // //
// // // //       /// sort by usage
// // // //       cleaned.sort((a, b) =>
// // // //           (int.tryParse(b.totalTimeInForeground ?? "0") ?? 0)
// // // //               .compareTo(int.tryParse(a.totalTimeInForeground ?? "0") ?? 0));
// // // //
// // // //       setState(() {
// // // //         usageList = cleaned;
// // // //         loading = false;
// // // //       });
// // // //
// // // //     } catch (e) {
// // // //
// // // //       setState(() {
// // // //         loading = false;
// // // //       });
// // // //
// // // //     }
// // // //   }
// // // //
// // // //   /// FORMAT TIME
// // // //   String formatTime(String? millis) {
// // // //
// // // //     int ms = int.tryParse(millis ?? "0") ?? 0;
// // // //
// // // //     int seconds = ms ~/ 1000;
// // // //     int minutes = seconds ~/ 60;
// // // //     int hours = minutes ~/ 60;
// // // //
// // // //     minutes = minutes % 60;
// // // //
// // // //     if (hours > 0) {
// // // //       return "${hours}h ${minutes}m";
// // // //     }
// // // //
// // // //     return "${minutes}m";
// // // //   }
// // // //
// // // //   /// APP CARD
// // // //   Widget appCard(UsageInfo info) {
// // // //
// // // //     ApplicationWithIcon? app = installedApps[info.packageName];
// // // //
// // // //     Uint8List? icon = app?.icon;
// // // //
// // // //     String name = app?.appName ?? "Unknown App";
// // // //
// // // //     return Card(
// // // //       elevation: 3,
// // // //       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// // // //
// // // //       shape: RoundedRectangleBorder(
// // // //         borderRadius: BorderRadius.circular(12),
// // // //       ),
// // // //
// // // //       child: ListTile(
// // // //
// // // //         leading: icon != null
// // // //             ? Image.memory(icon, width: 40, height: 40)
// // // //             : const Icon(Icons.apps),
// // // //
// // // //         title: Text(
// // // //           name,
// // // //           style: const TextStyle(
// // // //               fontWeight: FontWeight.w600
// // // //           ),
// // // //         ),
// // // //
// // // //         subtitle: Text(
// // // //             "Used on ${selectedDate.day}-${selectedDate.month}-${selectedDate.year}"
// // // //         ),
// // // //
// // // //         trailing: Text(
// // // //           formatTime(info.totalTimeInForeground),
// // // //           style: const TextStyle(
// // // //               fontWeight: FontWeight.bold,
// // // //               fontSize: 16
// // // //           ),
// // // //         ),
// // // //
// // // //         /// TAP DISABLED
// // // //         enabled: false,
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //
// // // //     return Scaffold(
// // // //
// // // //       appBar: AppBar(
// // // //         title: const Text("Usage Analytics"),
// // // //         centerTitle: true,
// // // //       ),
// // // //
// // // //       body: Column(
// // // //
// // // //         children: [
// // // //
// // // //           const SizedBox(height: 10),
// // // //
// // // //           /// DATE PICKER BUTTON
// // // //           Padding(
// // // //             padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //
// // // //             child: InkWell(
// // // //
// // // //               onTap: pickDate,
// // // //
// // // //               child: Container(
// // // //
// // // //                 padding: const EdgeInsets.all(12),
// // // //
// // // //                 decoration: BoxDecoration(
// // // //                   color: Colors.purple.shade200,
// // // //                   borderRadius: BorderRadius.circular(10),
// // // //                 ),
// // // //
// // // //                 child: Row(
// // // //
// // // //                   mainAxisAlignment: MainAxisAlignment.center,
// // // //
// // // //                   children: [
// // // //
// // // //                     const Icon(Icons.calendar_today,
// // // //                         color: Colors.white),
// // // //
// // // //                     const SizedBox(width: 12),
// // // //
// // // //                     Text(
// // // //                       "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}",
// // // //                       style: const TextStyle(
// // // //                           color: Colors.white,
// // // //                           fontWeight: FontWeight.bold
// // // //                       ),
// // // //                     ),
// // // //
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ),
// // // //
// // // //           const SizedBox(height: 10),
// // // //
// // // //           Expanded(
// // // //
// // // //             child: loading
// // // //                 ? const Center(
// // // //                 child: CircularProgressIndicator())
// // // //                 : usageList.isEmpty
// // // //                 ? const Center(
// // // //                 child: Text("No usage data"))
// // // //                 : ListView.builder(
// // // //               itemCount: usageList.length,
// // // //               itemBuilder: (c, i) =>
// // // //                   appCard(usageList[i]),
// // // //             ),
// // // //           ),
// // // //
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // // import 'dart:typed_data';
// // // import 'package:flutter/material.dart';
// // // import 'package:usage_stats/usage_stats.dart';
// // // import 'package:device_apps/device_apps.dart';
// // //
// // // class UsageAnalyticsScreen extends StatefulWidget {
// // //   const UsageAnalyticsScreen({super.key});
// // //
// // //   @override
// // //   State<UsageAnalyticsScreen> createState() => _UsageAnalyticsScreenState();
// // // }
// // //
// // // class _UsageAnalyticsScreenState extends State<UsageAnalyticsScreen> {
// // //
// // //   List<UsageInfo> usageList = [];
// // //   List<UsageInfo> filteredList = [];
// // //
// // //   Map<String, ApplicationWithIcon> installedApps = {};
// // //
// // //   bool loading = true;
// // //   String search = "";
// // //
// // //   DateTime selectedDate = DateTime.now();
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     loadInstalledApps();
// // //   }
// // //
// // //   /// LOAD APPS
// // //   Future<void> loadInstalledApps() async {
// // //
// // //     List<Application> apps =
// // //     await DeviceApps.getInstalledApplications(
// // //       includeSystemApps: false,
// // //       includeAppIcons: true,
// // //     );
// // //
// // //     for (var app in apps) {
// // //       if (app is ApplicationWithIcon) {
// // //         installedApps[app.packageName] = app;
// // //       }
// // //     }
// // //
// // //     await loadUsageForDate(selectedDate);
// // //   }
// // //
// // //   /// LOAD USAGE
// // //   Future<void> loadUsageForDate(DateTime date) async {
// // //
// // //     setState(() => loading = true);
// // //
// // //     DateTime start =
// // //     DateTime(date.year, date.month, date.day);
// // //
// // //     DateTime end = start.add(const Duration(days: 1));
// // //
// // //     List<UsageInfo> info =
// // //     await UsageStats.queryUsageStats(start, end);
// // //
// // //     info.removeWhere(
// // //             (e) => !installedApps.containsKey(e.packageName));
// // //
// // //     info.removeWhere(
// // //             (e) => int.tryParse(e.totalTimeInForeground ?? "0") == 0);
// // //
// // //     Map<String, UsageInfo> unique = {};
// // //     for (var e in info) {
// // //       unique[e.packageName ?? ""] = e;
// // //     }
// // //
// // //     List<UsageInfo> cleaned = unique.values.toList();
// // //
// // //     cleaned.sort((a, b) =>
// // //         (int.tryParse(b.totalTimeInForeground ?? "0") ?? 0)
// // //             .compareTo(int.tryParse(a.totalTimeInForeground ?? "0") ?? 0));
// // //
// // //     setState(() {
// // //       usageList = cleaned;
// // //       filteredList = cleaned;
// // //       loading = false;
// // //     });
// // //   }
// // //
// // //   /// FORMAT TIME
// // //   String formatTime(String? millis) {
// // //     int ms = int.tryParse(millis ?? "0") ?? 0;
// // //
// // //     int sec = ms ~/ 1000;
// // //     int min = sec ~/ 60;
// // //     int hr = min ~/ 60;
// // //
// // //     min = min % 60;
// // //
// // //     return hr > 0 ? "${hr}h ${min}m" : "${min}m";
// // //   }
// // //
// // //   /// TOTAL SCREEN TIME
// // //   int getTotalTime() {
// // //     int total = 0;
// // //
// // //     for (var e in usageList) {
// // //       total += int.tryParse(e.totalTimeInForeground ?? "0") ?? 0;
// // //     }
// // //
// // //     return total;
// // //   }
// // //
// // //   /// SEARCH
// // //   void searchApp(String val) {
// // //     setState(() {
// // //       search = val;
// // //
// // //       filteredList = usageList.where((e) {
// // //         String name =
// // //             installedApps[e.packageName]?.appName ?? "";
// // //         return name.toLowerCase().contains(val.toLowerCase());
// // //       }).toList();
// // //     });
// // //   }
// // //
// // //   /// APP CARD
// // //   Widget appCard(UsageInfo info) {
// // //
// // //     ApplicationWithIcon? app = installedApps[info.packageName];
// // //     Uint8List? icon = app?.icon;
// // //     String name = app?.appName ?? "Unknown";
// // //
// // //     int total = getTotalTime();
// // //     int current =
// // //         int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;
// // //
// // //     double percent = total == 0 ? 0 : current / total;
// // //
// // //     return Card(
// // //       elevation: 4,
// // //       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// // //
// // //       shape: RoundedRectangleBorder(
// // //           borderRadius: BorderRadius.circular(15)),
// // //
// // //       child: ListTile(
// // //
// // //         leading: icon != null
// // //             ? ClipRRect(
// // //           borderRadius: BorderRadius.circular(10),
// // //           child: Image.memory(icon, width: 40),
// // //         )
// // //             : const Icon(Icons.apps),
// // //
// // //         title: Text(name,
// // //             style: const TextStyle(fontWeight: FontWeight.bold)),
// // //
// // //         subtitle: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             Text(formatTime(info.totalTimeInForeground)),
// // //
// // //             const SizedBox(height: 4),
// // //
// // //             LinearProgressIndicator(
// // //               value: percent,
// // //               minHeight: 5,
// // //             ),
// // //           ],
// // //         ),
// // //
// // //         /// 🔥 TAP → OPEN APP
// // //         onTap: () {
// // //           DeviceApps.openApp(info.packageName!);
// // //         },
// // //
// // //         /// 🔥 LONG PRESS → QUICK FOCUS
// // //         onLongPress: () {
// // //           ScaffoldMessenger.of(context).showSnackBar(
// // //             SnackBar(content: Text("Focus mode coming soon 🔒")),
// // //           );
// // //         },
// // //       ),
// // //     );
// // //   }
// // //
// // //   /// TOP HEADER
// // //   Widget topSection() {
// // //
// // //     int total = getTotalTime();
// // //
// // //     return Container(
// // //       margin: const EdgeInsets.all(12),
// // //       padding: const EdgeInsets.all(16),
// // //
// // //       decoration: BoxDecoration(
// // //         gradient: const LinearGradient(
// // //             colors: [Colors.purple, Colors.deepPurple]),
// // //         borderRadius: BorderRadius.circular(20),
// // //       ),
// // //
// // //       child: Column(
// // //         children: [
// // //
// // //           const Text("Total Screen Time",
// // //               style: TextStyle(color: Colors.white70)),
// // //
// // //           const SizedBox(height: 8),
// // //
// // //           Text(
// // //             formatTime(total.toString()),
// // //             style: const TextStyle(
// // //                 color: Colors.white,
// // //                 fontSize: 28,
// // //                 fontWeight: FontWeight.bold),
// // //           ),
// // //
// // //         ],
// // //       ),
// // //     );
// // //   }
// // //
// // //   /// SEARCH BAR
// // //   Widget searchBar() {
// // //     return Padding(
// // //       padding: const EdgeInsets.all(12),
// // //       child: TextField(
// // //         onChanged: searchApp,
// // //         decoration: InputDecoration(
// // //           hintText: "Search apps...",
// // //           prefixIcon: const Icon(Icons.search),
// // //           border: OutlineInputBorder(
// // //               borderRadius: BorderRadius.circular(12)),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //
// // //     return Scaffold(
// // //
// // //       appBar: AppBar(
// // //         title: const Text("📊 Usage Analytics"),
// // //         centerTitle: true,
// // //       ),
// // //
// // //       body: RefreshIndicator(
// // //
// // //         onRefresh: () => loadUsageForDate(selectedDate),
// // //
// // //         child: loading
// // //             ? const Center(child: CircularProgressIndicator())
// // //             : Column(
// // //           children: [
// // //
// // //             topSection(),
// // //
// // //             searchBar(),
// // //
// // //             Expanded(
// // //               child: filteredList.isEmpty
// // //                   ? const Center(child: Text("No data"))
// // //                   : ListView.builder(
// // //                 itemCount: filteredList.length,
// // //                 itemBuilder: (c, i) =>
// // //                     appCard(filteredList[i]),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // import 'dart:async';
// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:usage_stats/usage_stats.dart';
// // import 'package:device_apps/device_apps.dart';
// //
// // class UsageAnalyticsScreen extends StatefulWidget {
// //   const UsageAnalyticsScreen({super.key});
// //
// //   @override
// //   State<UsageAnalyticsScreen> createState() => _UsageAnalyticsScreenState();
// // }
// //
// // class _UsageAnalyticsScreenState extends State<UsageAnalyticsScreen> {
// //
// //   List<UsageInfo> usageList = [];
// //   List<UsageInfo> filteredList = [];
// //
// //   Map<String, ApplicationWithIcon> installedApps = {};
// //
// //   bool loading = true;
// //   String search = "";
// //
// //   DateTime selectedDate = DateTime.now();
// //
// //   Timer? liveTimer;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadInstalledApps();
// //
// //     /// 🔥 REALTIME REFRESH EVERY 5 SEC
// //     liveTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
// //       loadUsageForDate(selectedDate, silent: true);
// //     });
// //   }
// //
// //   @override
// //   void dispose() {
// //     liveTimer?.cancel();
// //     super.dispose();
// //   }
// //
// //   /// LOAD APPS
// //   Future<void> loadInstalledApps() async {
// //
// //     List<Application> apps =
// //     await DeviceApps.getInstalledApplications(
// //       includeSystemApps: false,
// //       includeAppIcons: true,
// //     );
// //
// //     for (var app in apps) {
// //       if (app is ApplicationWithIcon) {
// //         installedApps[app.packageName] = app;
// //       }
// //     }
// //
// //     await loadUsageForDate(selectedDate);
// //   }
// //
// //   /// LOAD USAGE (REALTIME FIX)
// //   Future<void> loadUsageForDate(DateTime date, {bool silent = false}) async {
// //
// //     if (!silent) {
// //       setState(() => loading = true);
// //     }
// //
// //     DateTime start =
// //     DateTime(date.year, date.month, date.day);
// //
// //     /// 🔥 END = NOW (REALTIME)
// //     DateTime end = DateTime.now();
// //
// //     List<UsageInfo> info =
// //     await UsageStats.queryUsageStats(start, end);
// //
// //     info.removeWhere(
// //             (e) => !installedApps.containsKey(e.packageName));
// //
// //     info.removeWhere(
// //             (e) => int.tryParse(e.totalTimeInForeground ?? "0") == 0);
// //
// //     Map<String, UsageInfo> unique = {};
// //     for (var e in info) {
// //       unique[e.packageName ?? ""] = e;
// //     }
// //
// //     List<UsageInfo> cleaned = unique.values.toList();
// //
// //     cleaned.sort((a, b) =>
// //         (int.tryParse(b.totalTimeInForeground ?? "0") ?? 0)
// //             .compareTo(int.tryParse(a.totalTimeInForeground ?? "0") ?? 0));
// //
// //     setState(() {
// //       usageList = cleaned;
// //       filteredList = cleaned;
// //       loading = false;
// //     });
// //   }
// //
// //   /// FORMAT TIME
// //   String formatTime(String? millis) {
// //     int ms = int.tryParse(millis ?? "0") ?? 0;
// //
// //     int sec = ms ~/ 1000;
// //     int min = sec ~/ 60;
// //     int hr = min ~/ 60;
// //
// //     min = min % 60;
// //
// //     return hr > 0 ? "${hr}h ${min}m" : "${min}m";
// //   }
// //
// //   /// TOTAL SCREEN TIME (FIXED)
// //   int getTotalTime() {
// //     int total = 0;
// //
// //     for (var e in usageList) {
// //       total += int.tryParse(e.totalTimeInForeground ?? "0") ?? 0;
// //     }
// //
// //     return total;
// //   }
// //
// //   /// SEARCH
// //   void searchApp(String val) {
// //     setState(() {
// //       search = val;
// //
// //       filteredList = usageList.where((e) {
// //         String name =
// //             installedApps[e.packageName]?.appName ?? "";
// //         return name.toLowerCase().contains(val.toLowerCase());
// //       }).toList();
// //     });
// //   }
// //
// //   /// APP CARD
// //   Widget appCard(UsageInfo info, int index) {
// //
// //     ApplicationWithIcon? app = installedApps[info.packageName];
// //     Uint8List? icon = app?.icon;
// //     String name = app?.appName ?? "Unknown";
// //
// //     int total = getTotalTime();
// //     int current =
// //         int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;
// //
// //     double percent = total == 0 ? 0 : current / total;
// //
// //     return Card(
// //       elevation: index < 3 ? 6 : 3,
// //       color: index < 3 ? Colors.purple.shade50 : null,
// //
// //       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //
// //       shape: RoundedRectangleBorder(
// //           borderRadius: BorderRadius.circular(15)),
// //
// //       child: ListTile(
// //
// //         leading: icon != null
// //             ? ClipRRect(
// //           borderRadius: BorderRadius.circular(10),
// //           child: Image.memory(icon, width: 40),
// //         )
// //             : const Icon(Icons.apps),
// //
// //         title: Text(name,
// //             style: const TextStyle(fontWeight: FontWeight.bold)),
// //
// //         subtitle: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(formatTime(info.totalTimeInForeground)),
// //
// //             const SizedBox(height: 4),
// //
// //             LinearProgressIndicator(value: percent),
// //           ],
// //         ),
// //
// //         trailing: index < 3
// //             ? const Icon(Icons.star, color: Colors.orange)
// //             : null,
// //
// //         /// OPEN APP
// //         onTap: () {
// //           DeviceApps.openApp(info.packageName!);
// //         },
// //       ),
// //     );
// //   }
// //
// //   /// HEADER
// //   Widget topSection() {
// //
// //     int total = getTotalTime();
// //
// //     return Container(
// //       margin: const EdgeInsets.all(12),
// //       padding: const EdgeInsets.all(16),
// //
// //       decoration: BoxDecoration(
// //         gradient: const LinearGradient(
// //             colors: [Colors.deepPurple, Colors.purple]),
// //         borderRadius: BorderRadius.circular(20),
// //       ),
// //
// //       child: Column(
// //         children: [
// //
// //           const Text("🔥 Total Screen Time",
// //               style: TextStyle(color: Colors.white70)),
// //
// //           const SizedBox(height: 8),
// //
// //           Text(
// //             formatTime(total.toString()),
// //             style: const TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 28,
// //                 fontWeight: FontWeight.bold),
// //           ),
// //
// //         ],
// //       ),
// //     );
// //   }
// //
// //   /// SEARCH BAR
// //   Widget searchBar() {
// //     return Padding(
// //       padding: const EdgeInsets.all(12),
// //       child: TextField(
// //         onChanged: searchApp,
// //         decoration: InputDecoration(
// //           hintText: "Search apps...",
// //           prefixIcon: const Icon(Icons.search),
// //           border: OutlineInputBorder(
// //               borderRadius: BorderRadius.circular(12)),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //
// //       appBar: AppBar(
// //         title: const Text("📊 Usage Analytics Pro"),
// //         centerTitle: true,
// //       ),
// //
// //       body: RefreshIndicator(
// //
// //         onRefresh: () => loadUsageForDate(selectedDate),
// //
// //         child: loading
// //             ? const Center(child: CircularProgressIndicator())
// //             : Column(
// //           children: [
// //
// //             topSection(),
// //
// //             searchBar(),
// //
// //             Expanded(
// //               child: filteredList.isEmpty
// //                   ? const Center(child: Text("No data"))
// //                   : ListView.builder(
// //                 itemCount: filteredList.length,
// //                 itemBuilder: (c, i) =>
// //                     appCard(filteredList[i], i),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:async';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:usage_stats/usage_stats.dart';
// import 'package:device_apps/device_apps.dart';
//
// class UsageAnalyticsScreen extends StatefulWidget {
//   const UsageAnalyticsScreen({super.key});
//
//   @override
//   State<UsageAnalyticsScreen> createState() => _UsageAnalyticsScreenState();
// }
//
// class _UsageAnalyticsScreenState extends State<UsageAnalyticsScreen> {
//
//   List<UsageInfo> usageList = [];
//   List<UsageInfo> filteredList = [];
//
//   Map<String, ApplicationWithIcon> installedApps = {};
//
//   bool loading = true;
//   String search = "";
//
//   DateTime selectedDate = DateTime.now();
//
//   Timer? liveTimer;
//
//   /// 🔥 REALTIME TRACKING
//   String? currentApp;
//   DateTime? lastCheckTime;
//   int extraTime = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     loadInstalledApps();
//
//     /// 🔥 REALTIME UPDATE
//     liveTimer = Timer.periodic(const Duration(seconds: 2), (timer) async {
//       await trackCurrentApp();
//       loadUsageForDate(selectedDate, silent: true);
//     });
//   }
//
//   @override
//   void dispose() {
//     liveTimer?.cancel();
//     super.dispose();
//   }
//
//   /// LOAD INSTALLED APPS
//   Future<void> loadInstalledApps() async {
//
//     List<Application> apps =
//     await DeviceApps.getInstalledApplications(
//       includeSystemApps: false,
//       includeAppIcons: true,
//     );
//
//     for (var app in apps) {
//       if (app is ApplicationWithIcon) {
//         installedApps[app.packageName] = app;
//       }
//     }
//
//     await loadUsageForDate(selectedDate);
//   }
//
//   /// 🔥 TRACK CURRENT APP (MAIN FIX)
//   Future<void> trackCurrentApp() async {
//     try {
//       List<EventUsageInfo> events =
//       await UsageStats.queryEvents(
//         DateTime.now().subtract(const Duration(seconds: 5)),
//         DateTime.now(),
//       );
//
//       if (events.isNotEmpty) {
//
//         String? lastApp = events.last.packageName;
//
//         if (currentApp == lastApp) {
//           extraTime += DateTime.now()
//               .difference(lastCheckTime ?? DateTime.now())
//               .inMilliseconds;
//         } else {
//           currentApp = lastApp;
//           extraTime = 0; // reset when app changes
//         }
//
//         lastCheckTime = DateTime.now();
//       }
//     } catch (e) {}
//   }
//
//   /// LOAD USAGE
//   Future<void> loadUsageForDate(DateTime date,
//       {bool silent = false}) async {
//
//     if (!silent) setState(() => loading = true);
//
//     DateTime start =
//     DateTime(date.year, date.month, date.day);
//
//     DateTime end = DateTime.now();
//
//     List<UsageInfo> info =
//     await UsageStats.queryUsageStats(start, end);
//
//     info.removeWhere(
//             (e) => !installedApps.containsKey(e.packageName));
//
//     info.removeWhere(
//             (e) => int.tryParse(e.totalTimeInForeground ?? "0") == 0);
//
//     Map<String, UsageInfo> unique = {};
//     for (var e in info) {
//       unique[e.packageName ?? ""] = e;
//     }
//
//     List<UsageInfo> cleaned = unique.values.toList();
//
//     cleaned.sort((a, b) =>
//         (int.tryParse(b.totalTimeInForeground ?? "0") ?? 0)
//             .compareTo(int.tryParse(a.totalTimeInForeground ?? "0") ?? 0));
//
//     setState(() {
//       usageList = cleaned;
//       filteredList = cleaned;
//       loading = false;
//     });
//   }
//
//   /// FORMAT TIME
//   String formatTime(int ms) {
//     int sec = ms ~/ 1000;
//     int min = sec ~/ 60;
//     int hr = min ~/ 60;
//
//     min = min % 60;
//
//     return hr > 0 ? "${hr}h ${min}m" : "${min}m";
//   }
//
//   /// 🔥 TOTAL TIME FIXED
//   int getTotalTime() {
//     int total = 0;
//
//     for (var e in usageList) {
//       total += int.tryParse(e.totalTimeInForeground ?? "0") ?? 0;
//     }
//
//     total += extraTime; // realtime add
//
//     return total;
//   }
//
//   /// SEARCH
//   void searchApp(String val) {
//     setState(() {
//       search = val;
//
//       filteredList = usageList.where((e) {
//         String name =
//             installedApps[e.packageName]?.appName ?? "";
//         return name.toLowerCase().contains(val.toLowerCase());
//       }).toList();
//     });
//   }
//
//   /// APP CARD
//   Widget appCard(UsageInfo info, int index) {
//
//     ApplicationWithIcon? app = installedApps[info.packageName];
//
//     Uint8List? icon = app?.icon;
//     String name = app?.appName ?? "Unknown";
//
//     int current =
//         int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;
//
//     /// 🔥 ADD REALTIME FOR CURRENT APP
//     if (info.packageName == currentApp) {
//       current += extraTime;
//     }
//
//     int total = getTotalTime();
//     double percent = total == 0 ? 0 : current / total;
//
//     return Card(
//       elevation: index < 3 ? 6 : 3,
//       color: index < 3 ? Colors.purple.shade50 : null,
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//
//       shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(15)),
//
//       child: ListTile(
//
//         leading: icon != null
//             ? ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: Image.memory(icon, width: 40),
//         )
//             : const Icon(Icons.apps),
//
//         title: Text(name,
//             style: const TextStyle(fontWeight: FontWeight.bold)),
//
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(formatTime(current)),
//
//             const SizedBox(height: 4),
//
//             LinearProgressIndicator(value: percent),
//           ],
//         ),
//
//         trailing: index < 3
//             ? const Icon(Icons.star, color: Colors.orange)
//             : null,
//
//         onTap: () {
//           DeviceApps.openApp(info.packageName!);
//         },
//       ),
//     );
//   }
//
//   /// HEADER
//   Widget topSection() {
//
//     int total = getTotalTime();
//
//     return Container(
//       margin: const EdgeInsets.all(12),
//       padding: const EdgeInsets.all(16),
//
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//             colors: [Colors.deepPurple, Colors.purple]),
//         borderRadius: BorderRadius.circular(20),
//       ),
//
//       child: Column(
//         children: [
//
//           const Text("🔥 Total Screen Time",
//               style: TextStyle(color: Colors.white70)),
//
//           const SizedBox(height: 8),
//
//           Text(
//             formatTime(total),
//             style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold),
//           ),
//
//         ],
//       ),
//     );
//   }
//
//   /// SEARCH BAR
//   Widget searchBar() {
//     return Padding(
//       padding: const EdgeInsets.all(12),
//       child: TextField(
//         onChanged: searchApp,
//         decoration: InputDecoration(
//           hintText: "Search apps...",
//           prefixIcon: const Icon(Icons.search),
//           border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text("📊 Usage Analytics Pro"),
//         centerTitle: true,
//       ),
//
//       body: RefreshIndicator(
//
//         onRefresh: () => loadUsageForDate(selectedDate),
//
//         child: loading
//             ? const Center(child: CircularProgressIndicator())
//             : Column(
//           children: [
//
//             topSection(),
//
//             searchBar(),
//
//             Expanded(
//               child: filteredList.isEmpty
//                   ? const Center(child: Text("No data"))
//                   : ListView.builder(
//                 itemCount: filteredList.length,
//                 itemBuilder: (c, i) =>
//                     appCard(filteredList[i], i),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }