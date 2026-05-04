// //
// // import 'dart:async';
// // import 'package:flutter/material.dart';
// // import 'package:usage_stats/usage_stats.dart';
// // import 'package:device_apps/device_apps.dart';
// //
// // class FocusModeScreen extends StatefulWidget {
// //   const FocusModeScreen({super.key});
// //
// //   @override
// //   State<FocusModeScreen> createState() => _FocusModeScreenState();
// // }
// //
// // class _FocusModeScreenState extends State<FocusModeScreen> {
// //
// //   int focusMinutes = 25;
// //   int remainingSeconds = 1500;
// //
// //   Timer? timer;
// //   Timer? monitor;
// //
// //   bool running = false;
// //
// //   int distractions = 0;
// //   int focusScore = 100;
// //
// //   String aiSuggestion = "Start a focus session to get AI suggestions.";
// //
// //   String lastDetectedApp = "";
// //
// //   /// Apps that should be blocked
// //   final List<String> distractionApps = [
// //     "instagram",
// //     "youtube",
// //     "facebook",
// //     "tiktok",
// //     "snapchat"
// //   ];
// //
// //   /// START FOCUS SESSION
// //   void startFocus() {
// //
// //     setState(() {
// //       running = true;
// //       remainingSeconds = focusMinutes * 60;
// //       distractions = 0;
// //       focusScore = 100;
// //       aiSuggestion = "Focus session started. Stay productive!";
// //     });
// //
// //     timer?.cancel();
// //
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //
// //       if (remainingSeconds <= 0) {
// //         finishFocus();
// //         return;
// //       }
// //
// //       setState(() {
// //         remainingSeconds--;
// //       });
// //
// //     });
// //
// //     startMonitoring();
// //   }
// //
// //   /// STOP SESSION
// //   void stopFocus() {
// //
// //     timer?.cancel();
// //     monitor?.cancel();
// //
// //     setState(() {
// //       running = false;
// //       aiSuggestion = "Focus session stopped.";
// //     });
// //   }
// //
// //   /// REAL TIME APP MONITORING
// //   void startMonitoring() {
// //
// //     monitor?.cancel();
// //
// //     monitor = Timer.periodic(const Duration(seconds: 5), (t) async {
// //
// //       try {
// //
// //         DateTime end = DateTime.now();
// //         DateTime start = end.subtract(const Duration(seconds: 5));
// //
// //         List<EventUsageInfo> events =
// //         await UsageStats.queryEvents(start, end);
// //
// //         for (var event in events) {
// //
// //           if (event.eventType == 1) {
// //
// //             String pkg = event.packageName ?? "";
// //
// //             if (pkg.isEmpty) continue;
// //
// //             if (pkg == lastDetectedApp) continue;
// //
// //             lastDetectedApp = pkg;
// //
// //             for (String bad in distractionApps) {
// //
// //               if (pkg.toLowerCase().contains(bad)) {
// //
// //                 distractions++;
// //
// //                 focusScore -= 5;
// //
// //                 if (focusScore < 0) {
// //                   focusScore = 0;
// //                 }
// //
// //                 aiSuggestion =
// //                 "Distraction app blocked during focus mode.";
// //
// //                 /// Block app → return to launcher
// //                 DeviceApps.openApp("com.android.launcher");
// //
// //                 if (mounted) {
// //                   ScaffoldMessenger.of(context).showSnackBar(
// //                     const SnackBar(
// //                       content:
// //                       Text("Distraction detected! App blocked."),
// //                       duration: Duration(seconds: 2),
// //                     ),
// //                   );
// //                 }
// //
// //                 break;
// //               }
// //             }
// //           }
// //         }
// //
// //         if (mounted) {
// //           setState(() {});
// //         }
// //
// //       } catch (e) {
// //         debugPrint("UsageStats error: $e");
// //       }
// //
// //     });
// //   }
// //
// //   /// FINISH SESSION
// //   void finishFocus() {
// //
// //     timer?.cancel();
// //     monitor?.cancel();
// //
// //     setState(() {
// //       running = false;
// //       aiSuggestion = generateAISuggestion();
// //     });
// //
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       const SnackBar(content: Text("Focus session completed")),
// //     );
// //   }
// //
// //   /// AI RESULT
// //   String generateAISuggestion() {
// //
// //     if (distractions == 0) {
// //       return "Excellent focus! No distractions detected.";
// //     }
// //
// //     if (distractions < 3) {
// //       return "Good focus! Try reducing social media.";
// //     }
// //
// //     return "Too many distractions detected.";
// //   }
// //
// //   /// TIMER FORMAT
// //   String formatTime() {
// //
// //     int m = remainingSeconds ~/ 60;
// //     int s = remainingSeconds % 60;
// //
// //     return "$m:${s.toString().padLeft(2, "0")}";
// //   }
// //
// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     monitor?.cancel();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //
// //       appBar: AppBar(
// //         title: const Text("AI Focus Mode"),
// //         centerTitle: true,
// //       ),
// //
// //       body: Padding(
// //         padding: const EdgeInsets.all(20),
// //
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //
// //           children: [
// //
// //             /// TIMER
// //             Container(
// //               padding: const EdgeInsets.all(40),
// //
// //               decoration: BoxDecoration(
// //                 shape: BoxShape.circle,
// //                 color: Colors.deepPurple.shade100,
// //               ),
// //
// //               child: Text(
// //                 formatTime(),
// //                 style: const TextStyle(
// //                   fontSize: 40,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),
// //             ),
// //
// //             const SizedBox(height: 30),
// //
// //             /// FOCUS SCORE
// //             Card(
// //               child: ListTile(
// //                 leading: const Icon(Icons.psychology),
// //                 title: const Text("Focus Score"),
// //                 trailing: Text("$focusScore"),
// //               ),
// //             ),
// //
// //             /// DISTRACTIONS
// //             Card(
// //               child: ListTile(
// //                 leading: const Icon(Icons.warning),
// //                 title: const Text("Distractions"),
// //                 trailing: Text("$distractions"),
// //               ),
// //             ),
// //
// //             /// AI MESSAGE
// //             Card(
// //               child: ListTile(
// //                 leading: const Icon(Icons.smart_toy),
// //                 title: const Text("AI Suggestion"),
// //                 subtitle: Text(aiSuggestion),
// //               ),
// //             ),
// //
// //             const SizedBox(height: 30),
// //
// //             /// BUTTONS
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //
// //                 ElevatedButton(
// //                   onPressed: running ? null : startFocus,
// //                   child: const Text("Start Focus"),
// //                 ),
// //
// //                 const SizedBox(width: 20),
// //
// //                 ElevatedButton(
// //                   onPressed: running ? stopFocus : null,
// //                   child: const Text("Stop"),
// //                 )
// //
// //               ],
// //             )
// //
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:usage_stats/usage_stats.dart';
// import 'package:device_apps/device_apps.dart';
//
// /// ================== GLOBAL ENGINE ==================
// class FocusEngine {
//
//   static final FocusEngine _instance = FocusEngine._internal();
//   factory FocusEngine() => _instance;
//   FocusEngine._internal();
//
//   int remainingSeconds = 1500;
//   int focusMinutes = 25;
//
//   bool running = false;
//
//   int distractions = 0;
//   int focusScore = 100;
//
//   String aiSuggestion = "Start focus session";
//
//   Timer? timer;
//   Timer? monitor;
//
//   String lastDetectedApp = "";
//
//   final List<String> distractionApps = [
//     "instagram",
//     "youtube",
//     "facebook",
//     "tiktok",
//     "snapchat"
//   ];
//
//   /// START
//   void start(VoidCallback refresh) {
//
//     running = true;
//     remainingSeconds = focusMinutes * 60;
//     distractions = 0;
//     focusScore = 100;
//
//     timer?.cancel();
//
//     timer = Timer.periodic(const Duration(seconds: 1), (t) {
//
//       if (remainingSeconds <= 0) {
//         stop();
//         aiSuggestion = "Focus session completed!";
//         return;
//       }
//
//       remainingSeconds--;
//       refresh();
//     });
//
//     startMonitoring(refresh);
//   }
//
//   /// STOP
//   void stop() {
//     timer?.cancel();
//     monitor?.cancel();
//     running = false;
//   }
//
//   /// MONITOR
//   void startMonitoring(VoidCallback refresh) {
//
//     monitor?.cancel();
//
//     monitor = Timer.periodic(const Duration(seconds: 5), (t) async {
//
//       try {
//
//         DateTime end = DateTime.now();
//         DateTime start = end.subtract(const Duration(seconds: 5));
//
//         List<EventUsageInfo> events =
//         await UsageStats.queryEvents(start, end);
//
//         for (var event in events) {
//
//           if (event.eventType == 1) {
//
//             String pkg = event.packageName ?? "";
//
//             if (pkg.isEmpty || pkg == lastDetectedApp) continue;
//
//             lastDetectedApp = pkg;
//
//             for (String bad in distractionApps) {
//
//               if (pkg.toLowerCase().contains(bad)) {
//
//                 distractions++;
//                 focusScore -= 5;
//
//                 if (focusScore < 0) focusScore = 0;
//
//                 aiSuggestion = "Blocked distraction app";
//
//                 DeviceApps.openApp("com.android.launcher");
//
//                 break;
//               }
//             }
//           }
//         }
//
//         refresh();
//
//       } catch (_) {}
//     });
//   }
//
//   String formatTime() {
//     int m = remainingSeconds ~/ 60;
//     int s = remainingSeconds % 60;
//     return "$m:${s.toString().padLeft(2, "0")}";
//   }
// }
//
// /// ================== UI SCREEN ==================
// class FocusModeScreen extends StatefulWidget {
//   const FocusModeScreen({super.key});
//
//   @override
//   State<FocusModeScreen> createState() => _FocusModeScreenState();
// }
//
// class _FocusModeScreenState extends State<FocusModeScreen> {
//
//   final engine = FocusEngine();
//
//   void refresh() {
//     if (mounted) setState(() {});
//   }
//
//   /// SET TIME
//   void chooseTime() {
//
//     int temp = engine.focusMinutes;
//
//     showDialog(
//       context: context,
//       builder: (_) {
//
//         return StatefulBuilder(
//           builder: (context, setModal) {
//
//             return AlertDialog(
//
//               title: const Text("Set Focus Time"),
//
//               content: DropdownButton<int>(
//                 value: temp,
//                 isExpanded: true,
//                 items: [5,10,15,25,30,45,60]
//                     .map((m)=>DropdownMenuItem(
//                   value: m,
//                   child: Text("$m minutes"),
//                 )).toList(),
//                 onChanged: (v){
//                   setModal(()=> temp = v!);
//                 },
//               ),
//
//               actions: [
//
//                 TextButton(
//                   onPressed: ()=>Navigator.pop(context),
//                   child: const Text("Cancel"),
//                 ),
//
//                 ElevatedButton(
//                   onPressed: (){
//                     engine.focusMinutes = temp;
//                     Navigator.pop(context);
//                     setState(() {});
//                   },
//                   child: const Text("Set"),
//                 )
//               ],
//             );
//           },
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context){
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text("AI Focus Mode"),
//         centerTitle: true,
//       ),
//
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//
//           children: [
//
//             /// TIMER
//             Container(
//               padding: const EdgeInsets.all(40),
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.deepPurple.shade100,
//               ),
//               child: Text(
//                 engine.formatTime(),
//                 style: const TextStyle(
//                   fontSize: 40,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// SET TIME BUTTON
//             ElevatedButton.icon(
//               onPressed: chooseTime,
//               icon: const Icon(Icons.timer),
//               label: Text("Set Time (${engine.focusMinutes} min)"),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// CARDS
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.psychology),
//                 title: const Text("Focus Score"),
//                 trailing: Text("${engine.focusScore}"),
//               ),
//             ),
//
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.warning),
//                 title: const Text("Distractions"),
//                 trailing: Text("${engine.distractions}"),
//               ),
//             ),
//
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.smart_toy),
//                 title: const Text("AI Suggestion"),
//                 subtitle: Text(engine.aiSuggestion),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// BUTTONS
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//
//                 ElevatedButton(
//                   onPressed: engine.running
//                       ? null
//                       : () => engine.start(refresh),
//                   child: const Text("Start"),
//                 ),
//
//                 const SizedBox(width: 20),
//
//                 ElevatedButton(
//                   onPressed: engine.running
//                       ? (){
//                     engine.stop();
//                     setState(() {});
//                   }
//                       : null,
//                   child: const Text("Stop"),
//                 ),
//
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// ================== ENGINE ==================
class FocusEngine {
  static final FocusEngine _instance = FocusEngine._internal();
  factory FocusEngine() => _instance;
  FocusEngine._internal();

  Map<String, int> appTimers = {};
  Map<String, Timer> activeTimers = {};

  final FlutterLocalNotificationsPlugin notifications =
  FlutterLocalNotificationsPlugin();

  Future<void> initNotification() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await notifications.initialize(settings);
  }

  Future<void> notify(String title, String body) async {
    const android = AndroidNotificationDetails(
      "focus_channel",
      "Focus Mode",
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: android);
    await notifications.show(0, title, body, details);
  }

  /// START TIMER
  Future<void> startTimer(
      String package, int minutes, VoidCallback refresh) async {
    await initNotification();

    int seconds = minutes * 60;
    appTimers[package] = seconds;

    await notify("Focus Started", "Locked for $minutes min");

    activeTimers[package]?.cancel();

    activeTimers[package] =
        Timer.periodic(const Duration(seconds: 1), (timer) async {
          if (appTimers[package]! <= 0) {
            timer.cancel();

            await notify("Time Up", "Focus ended!");

            /// FORCE BACK TO HOME (APP CLOSE)
            DeviceApps.openApp("com.android.launcher");

            appTimers.remove(package);
            activeTimers.remove(package);

            refresh();
            return;
          }

          appTimers[package] = appTimers[package]! - 1;
          refresh();
        });
  }

  /// STOP TIMER
  void stop(String package) {
    activeTimers[package]?.cancel();
    activeTimers.remove(package);
    appTimers.remove(package);
  }

  String format(int sec) {
    int m = sec ~/ 60;
    int s = sec % 60;
    return "$m:${s.toString().padLeft(2, "0")}";
  }
}

/// ================== UI ==================
class FocusModeScreen extends StatefulWidget {
  const FocusModeScreen({super.key});

  @override
  State<FocusModeScreen> createState() => _FocusModeScreenState();
}

class _FocusModeScreenState extends State<FocusModeScreen> {
  final engine = FocusEngine();

  List<Application> apps = [];

  @override
  void initState() {
    super.initState();
    loadApps();
  }

  void refresh() {
    if (mounted) setState(() {});
  }

  Future<void> loadApps() async {
    apps = await DeviceApps.getInstalledApplications(
      includeAppIcons: true,
      includeSystemApps: false,
    );
    setState(() {});
  }

  /// TIMER DIALOG
  void setTimer(String package, String name) {
    int time = 15;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setModal) => AlertDialog(
          title: Text("Focus Time - $name"),
          content: DropdownButton<int>(
            value: time,
            isExpanded: true,
            items: [1,5, 10, 15, 30, 45, 60]
                .map((e) => DropdownMenuItem(
              value: e,
              child: Text("$e minutes"),
            ))
                .toList(),
            onChanged: (v) => setModal(() => time = v!),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                engine.startTimer(package, time, refresh);
              },
              child: const Text("Start"),
            )
          ],
        ),
      ),
    );
  }

  /// UI LIST
  Widget buildList() {
    return Expanded(
      child: ListView.builder(
        itemCount: apps.length,
        itemBuilder: (context, i) {
          final app = apps[i];

          Uint8List? icon =
          app is ApplicationWithIcon ? app.icon : null;

          bool isRunning =
          engine.appTimers.containsKey(app.packageName);

          int remaining =
              engine.appTimers[app.packageName] ?? 0;

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6),

            child: ListTile(
              leading: icon != null
                  ? Image.memory(icon, width: 40)
                  : const Icon(Icons.apps),

              title: Text(app.appName),

              subtitle: isRunning
                  ? Text("⏳ ${engine.format(remaining)}")
                  : const Text("Focus OFF"),

              /// 🔥 TOGGLE BUTTON
              trailing: Switch(
                value: isRunning,
                activeColor: Colors.green,
                onChanged: (val) {
                  if (val) {
                    setTimer(app.packageName, app.appName);
                  } else {
                    engine.stop(app.packageName);
                    refresh();
                  }
                },
              ),

              onTap: () {
                if (!isRunning) {
                  setTimer(app.packageName, app.appName);
                }
              },
            ),
          );
        },
      ),
    );
  }

  /// MAIN UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🔥 Focus Mode"),
        centerTitle: true,
      ),

      body: Column(
        children: const [
          SizedBox(height: 10),
          Text(
            "Turn ON focus for any app",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),

      bottomSheet: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        child: buildList(),
      ),
    );
  }
}