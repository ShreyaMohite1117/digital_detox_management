import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:usage_stats/usage_stats.dart';

import '../services/limit_store.dart';
import '../services/usage_service.dart';
import '../services/usage_store.dart';

// class AppDashboardScreen extends StatefulWidget {
//   final String appName;
//   final String packageName;
//
//   const AppDashboardScreen({
//     super.key,
//     required this.appName,
//     required this.packageName,
//   });
//
//   @override
//   State<AppDashboardScreen> createState() => _AppDashboardScreenState();
// }
//
// class _AppDashboardScreenState extends State<AppDashboardScreen> {
//   Duration usage = Duration.zero;
//   bool loading = true;
//
//   // Example daily limit (can be made dynamic later)
//   final Duration dailyLimit = const Duration(hours: 2);
//
//   @override
//   void initState() {
//     super.initState();
//     loadUsage();
//   }
//
//   Future<void> loadUsage() async {
//     final end = DateTime.now();
//     final start = end.subtract(const Duration(days: 1));
//
//     try {
//       final stats = await UsageStats.queryUsageStats(start, end);
//
//       final app = stats.firstWhere(
//             (e) => e.packageName == widget.packageName,
//         orElse: () => UsageInfo(
//           packageName: widget.packageName,
//           totalTimeInForeground: "0",
//         ),
//       );
//
//       final millis =
//           int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
//
//       setState(() {
//         usage = Duration(milliseconds: millis);
//         loading = false;
//       });
//     } catch (_) {
//       setState(() => loading = false);
//     }
//   }
//
//   double get usagePercent {
//     if (dailyLimit.inMinutes == 0) return 0;
//     return (usage.inMinutes / dailyLimit.inMinutes)
//         .clamp(0.0, 1.0);
//   }
//
//   String format(Duration d) {
//     return "${d.inHours}h ${d.inMinutes % 60}m";
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.appName),
//         centerTitle: true,
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             /// 🔹 USAGE SUMMARY CARD
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16)),
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     const Text(
//                       "Today's Usage",
//                       style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     const SizedBox(height: 12),
//                     Text(
//                       format(usage),
//                       style: const TextStyle(
//                         fontSize: 36,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     LinearProgressIndicator(
//                       value: usagePercent,
//                       minHeight: 10,
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       "Limit: ${format(dailyLimit)}",
//                       style: const TextStyle(color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 24),
//
//             /// 🔹 SESSION INFO
//             const Text(
//               "Usage Insights",
//               style:
//               TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.timelapse),
//                 title: const Text("Remaining Time"),
//                 subtitle: Text(
//                   usage < dailyLimit
//                       ? format(dailyLimit - usage)
//                       : "Limit exceeded",
//                 ),
//               ),
//             ),
//
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.warning),
//                 title: const Text("Status"),
//                 subtitle: Text(
//                   usage < dailyLimit
//                       ? "Within daily limit"
//                       : "Over daily limit",
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 24),
//
//             /// 🔹 ACTIONS
//             const Text(
//               "Actions",
//               style:
//               TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.lock_clock),
//                 title: const Text("Set Daily Limit"),
//                 subtitle: const Text("Control how much you use this app"),
//                 onTap: () {
//                   // Future: open limit picker
//                 },
//               ),
//             ),
//
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.notifications),
//                 title: const Text("Add Reminder"),
//                 subtitle: const Text("Get notified when limit is near"),
//                 onTap: () {
//                   // Future: reminder setup
//                 },
//               ),
//             ),
//
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.self_improvement),
//                 title: const Text("Focus Mode"),
//                 subtitle: const Text("Temporarily block this app"),
//                 onTap: () {
//                   // Future: focus mode
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class AppDashboardScreen extends StatefulWidget {
  final String appName;
  final String packageName;

  const AppDashboardScreen({
    super.key,
    required this.appName,
    required this.packageName,
  });

  @override
  State<AppDashboardScreen> createState() => _AppDashboardScreenState();
}

// class _AppDashboardScreenState extends State<AppDashboardScreen> {
//   int limitMinutes = 30;
//   int usedSeconds = 0;
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }
//
//   Future<void> _loadData() async {
//     final seconds =
//     await UsageService.getUsageSeconds(widget.packageName);
//     final savedLimit =
//     await UsageService.getLimit(widget.packageName);
//
//     setState(() {
//       usedSeconds = seconds;
//       limitMinutes = savedLimit == 0 ? limitMinutes : savedLimit;
//       loading = false;
//     });
//   }
//
//   /// 🔥 SAVE LIMIT (WORKING)
//   Future<void> _setLimit() async {
//     await UsageService.setLimit(
//       widget.packageName,
//       limitMinutes,
//     );
//
//     await UsageService.startMonitoring();
//
//     if (!mounted) return;
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           "Limit saved: $limitMinutes minutes",
//         ),
//       ),
//     );
//   }
//
//   String _formatTime(int seconds) {
//     final h = seconds ~/ 3600;
//     final m = (seconds % 3600) ~/ 60;
//     final s = seconds % 60;
//
//     return '${h.toString().padLeft(2, '0')}:'
//         '${m.toString().padLeft(2, '0')}:'
//         '${s.toString().padLeft(2, '0')}';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.appName)),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Time Used Today",
//               style: Theme.of(context).textTheme.titleLarge,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               _formatTime(usedSeconds),
//               style: const TextStyle(
//                   fontSize: 28, fontWeight: FontWeight.bold),
//             ),
//
//             const Divider(height: 32),
//
//             Row(
//               children: [
//                 const Text("Set Daily Limit"),
//                 const Spacer(),
//                 DropdownButton<int>(
//                   value: limitMinutes,
//                   items: [5, 10, 15, 30, 45, 60]
//                       .map(
//                         (e) => DropdownMenuItem(
//                       value: e,
//                       child: Text("$e min"),
//                     ),
//                   )
//                       .toList(),
//                   onChanged: (v) =>
//                       setState(() => limitMinutes = v!),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 12),
//         ElevatedButton(
//           onPressed: () async {
//             // 1️⃣ Save for Android monitoring
//             await UsageService.setLimit(
//               widget.packageName,
//               limitMinutes,
//             );
//             await UsageService.startMonitoring();
//
//             // 2️⃣ Save for App Limits screen (Flutter side)
//             await LimitStore.saveLimit(
//               widget.packageName,
//               limitMinutes,
//             );
//
//             if (!mounted) return;
//
//             // 3️⃣ Just show confirmation (NO navigation)
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(
//                 content: Text("Limit saved successfully"),
//               ),
//             );
//           },
//           child: const Text("Save Limit"),
//         ),
//         //     ElevatedButton(
//         //       onPressed: _setLimit,
//         //       child: const Text("Save Limit"),
//         //     ),
//         //   ],
//         // ),
//
//       ],
//     ),
//       ),
//     );
//   }
// }
class _AppDashboardScreenState extends State<AppDashboardScreen>
    with WidgetsBindingObserver {
  int limitMinutes = 30;
  int usedSeconds = 0;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadData(); // initial load
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// 🔥 Refresh usage instantly when user returns to app
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _fetchUsage();
    }
  }

  /// Load usage + saved limit once
  Future<void> _loadData() async {
    final seconds = await UsageService.getUsageSeconds(widget.packageName);
    final savedLimit = await UsageService.getLimit(widget.packageName);

    if (!mounted) return;

    setState(() {
      usedSeconds = seconds;
      limitMinutes = savedLimit == 0 ? limitMinutes : savedLimit;
      loading = false;
    });
  }

  Future<void> _fetchUsage() async {
    try {
      final seconds =
      await UsageService.getUsageSeconds(widget.packageName);

      if (!mounted) return;

      setState(() {
        usedSeconds = seconds;
        loading = false;
      });

      // 🔥 REPORTS FIX
      // Save ONLY when real usage exists
      if (seconds > 0) {
        await UsageStore.saveTodayUsage(
          widget.packageName,
          seconds,
        );
      }
    } catch (e) {
      debugPrint("Usage fetch failed: $e");
    }
  }
  String _formatTime(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;

    return '${h.toString().padLeft(2, '0')}:'
        '${m.toString().padLeft(2, '0')}:'
        '${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.appName)),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Time Used Today",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _formatTime(usedSeconds),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Divider(height: 32),

                  Row(
                    children: [
                      const Text("Set Daily Limit"),
                      const Spacer(),
                      DropdownButton<int>(
                        value: limitMinutes,
                        items: [5, 10, 15, 30, 45, 60]
                            .map(
                              (e) => DropdownMenuItem(
                                value: e,
                                child: Text("$e min"),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => limitMinutes = v!),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () async {
                      // Android side (monitoring)
                      await UsageService.setLimit(
                        widget.packageName,
                        limitMinutes,
                      );
                      await UsageService.startMonitoring();

                      // Flutter side (App Limits screen)
                      await LimitStore.saveLimit(
                        widget.packageName,
                        limitMinutes,
                      );

                      if (!mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Limit saved successfully"),
                        ),
                      );
                    },
                    child: const Text("Save Limit"),
                  ),
                ],
              ),
            ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:usage_stats/usage_stats.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../services/notification_service.dart';
//
// class AppDashboardScreen extends StatefulWidget {
//   final String appName;
//   final String packageName;
//
//   const AppDashboardScreen({
//     super.key,
//     required this.appName,
//     required this.packageName,
//   });
//
//   @override
//   State<AppDashboardScreen> createState() => _AppDashboardScreenState();
// }
//
// class _AppDashboardScreenState extends State<AppDashboardScreen> {
//   Duration usage = Duration.zero;
//   bool loading = true;
//
//   Duration dailyLimit = const Duration(hours: 2);
//   bool focusModeOn = false;
//
//   @override
//   void initState() {
//     super.initState();
//     loadUsage();
//     loadSavedLimit();
//   }
//
//   // -------------------- DATA --------------------
//
//   Future<void> loadUsage() async {
//     try {
//       final end = DateTime.now();
//       final start = end.subtract(const Duration(days: 1));
//
//       final stats = await UsageStats.queryUsageStats(start, end);
//
//       final app = stats.firstWhere(
//             (e) => e.packageName == widget.packageName,
//         orElse: () => UsageInfo(
//           packageName: widget.packageName,
//           totalTimeInForeground: "0",
//         ),
//       );
//
//       final millis =
//           int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
//
//       setState(() {
//         usage = Duration(milliseconds: millis);
//         loading = false;
//       });
//     } catch (_) {
//       setState(() => loading = false);
//     }
//   }
//
//   Future<void> loadSavedLimit() async {
//     final prefs = await SharedPreferences.getInstance();
//     final minutes = prefs.getInt(widget.packageName);
//     if (minutes != null) {
//       setState(() => dailyLimit = Duration(minutes: minutes));
//     }
//   }
//
//   // -------------------- ACTIONS --------------------
//
//   Future<void> setDailyLimit() async {
//     final time = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay(
//         hour: dailyLimit.inHours,
//         minute: dailyLimit.inMinutes % 60,
//       ),
//     );
//
//     if (time != null) {
//       final newLimit =
//       Duration(hours: time.hour, minutes: time.minute);
//
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setInt(widget.packageName, newLimit.inMinutes);
//
//       setState(() => dailyLimit = newLimit);
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Daily limit updated")),
//       );
//     }
//   }
//
//   /// ✅ FIXED REMINDER (USER PICKS TIME)
//   Future<void> addReminder() async {
//     final picked = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );
//
//     if (picked == null) return;
//
//     final now = DateTime.now();
//     final reminderTime = DateTime(
//       now.year,
//       now.month,
//       now.day,
//       picked.hour,
//       picked.minute,
//     );
//
//     if (reminderTime.isBefore(now)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please select a future time")),
//       );
//       return;
//     }
//
//     await NotificationService.schedule(
//       id: widget.packageName.hashCode,
//       title: "Digital Detox Reminder",
//       body: "Time to stop using ${widget.appName}",
//       time: reminderTime,
//     );
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Reminder scheduled successfully")),
//     );
//   }
//
//   /// ✅ EXTRA: TAKE A BREAK
//   void takeBreakNow() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("Take a 10 min break from ${widget.appName}"),
//       ),
//     );
//   }
//
//   /// ✅ EXTRA: RESET STATS (LOCAL ONLY)
//   void resetStats() {
//     setState(() => usage = Duration.zero);
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Today's stats reset")),
//     );
//   }
//
//   // -------------------- UI HELPERS --------------------
//
//   double get usagePercent =>
//       dailyLimit.inMinutes == 0
//           ? 0
//           : (usage.inMinutes / dailyLimit.inMinutes).clamp(0.0, 1.0);
//
//   String format(Duration d) =>
//       "${d.inHours}h ${d.inMinutes % 60}m";
//
//   // -------------------- UI --------------------
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.appName)),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//
//           // 📊 USAGE CARD
//           Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16)),
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   const Text("Today's Usage",
//                       style: TextStyle(fontSize: 16)),
//                   const SizedBox(height: 8),
//                   Text(
//                     format(usage),
//                     style: const TextStyle(
//                         fontSize: 34,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 12),
//                   LinearProgressIndicator(
//                     value: usagePercent,
//                     minHeight: 10,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   const SizedBox(height: 6),
//                   Text("Daily Limit: ${format(dailyLimit)}"),
//                 ],
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 24),
//
//           const Text("Actions",
//               style:
//               TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//
//           const SizedBox(height: 12),
//
//           Card(
//             child: ListTile(
//               leading: const Icon(Icons.lock_clock),
//               title: const Text("Set Daily Limit"),
//               onTap: setDailyLimit,
//             ),
//           ),
//
//           Card(
//             child: ListTile(
//               leading: const Icon(Icons.notifications),
//               title: const Text("Add Reminder"),
//               onTap: addReminder,
//             ),
//           ),
//
//           Card(
//             child: ListTile(
//               leading: const Icon(Icons.free_breakfast),
//               title: const Text("Take a Break Now"),
//               onTap: takeBreakNow,
//             ),
//           ),
//
//           Card(
//             child: ListTile(
//               leading: const Icon(Icons.refresh),
//               title: const Text("Reset Today’s Stats"),
//               onTap: resetStats,
//             ),
//           ),
//
//           Card(
//             child: SwitchListTile(
//               secondary:
//               const Icon(Icons.self_improvement),
//               title: const Text("Focus Mode"),
//               value: focusModeOn,
//               onChanged: (v) {
//                 setState(() => focusModeOn = v);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text(
//                       v
//                           ? "Focus Mode enabled"
//                           : "Focus Mode disabled",
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
