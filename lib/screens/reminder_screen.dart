// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:device_apps/device_apps.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_overlay_window/flutter_overlay_window.dart';
//
// class ReminderScreen extends StatefulWidget {
//   const ReminderScreen({super.key});
//
//   @override
//   State<ReminderScreen> createState() => _ReminderScreenState();
// }
//
// class _ReminderScreenState extends State<ReminderScreen> {
//   List<Application> apps = [];
//
//   Map<String, int> limits = {};
//   Map<String, int> startTimes = {};
//   Map<String, bool> paused = {};
//
//   Timer? timer;
//
//   final ValueNotifier<int> ticker = ValueNotifier(0);
//
//   final FlutterLocalNotificationsPlugin notifications =
//       FlutterLocalNotificationsPlugin();
//
//   @override
//   void initState() {
//     super.initState();
//     checkOverlayPermission(); // added
//     initNotification();
//     loadApps();
//     loadLimits();
//     startTimer();
//   }
//
//   @override
//   void dispose() {
//     timer?.cancel();
//     ticker.dispose();
//     super.dispose();
//   }
//
//   /// OVERLAY PERMISSION
//   Future<void> checkOverlayPermission() async {
//     bool? granted = await FlutterOverlayWindow.isPermissionGranted();
//
//     if (granted != true) {
//       await FlutterOverlayWindow.requestPermission();
//     }
//   }
//
//   /// SHOW OVERLAY POPUP
//   Future<void> showOverlayPopup(String appName) async {
//     await FlutterOverlayWindow.showOverlay(
//       height: 260,
//       width: 320,
//       alignment: OverlayAlignment.center,
//       enableDrag: true,
//       overlayTitle: "$appName Limit Finished",
//       overlayContent: "Usage limit reached",
//     );
//   }
//
//   void initNotification() async {
//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const settings = InitializationSettings(android: android);
//     await notifications.initialize(settings);
//   }
//
//   Future showNotification(String title, String body) async {
//     const android = AndroidNotificationDetails(
//       "limit_channel",
//       "App Limit",
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//
//     const details = NotificationDetails(android: android);
//
//     await notifications.show(0, title, body, details);
//   }
//
//   Future saveLimits() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     prefs.setString("limits", jsonEncode(limits));
//     prefs.setString("startTimes", jsonEncode(startTimes));
//     prefs.setString("paused", jsonEncode(paused));
//   }
//
//   Future loadLimits() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     final l = prefs.getString("limits");
//     final s = prefs.getString("startTimes");
//     final p = prefs.getString("paused");
//
//     if (l != null) limits = Map<String, int>.from(jsonDecode(l));
//     if (s != null) startTimes = Map<String, int>.from(jsonDecode(s));
//     if (p != null) paused = Map<String, bool>.from(jsonDecode(p));
//
//     setState(() {});
//   }
//
//   void startTimer() {
//     timer?.cancel();
//
//     timer = Timer.periodic(const Duration(seconds: 1), (t) {
//       ticker.value++;
//
//       for (String pkg in limits.keys) {
//         if (paused[pkg] == true) continue;
//
//         int start = startTimes[pkg] ?? 0;
//         int limit = limits[pkg] ?? 0;
//
//         int used = (DateTime.now().millisecondsSinceEpoch - start) ~/ 1000;
//
//         if (used >= limit * 60) {
//           paused[pkg] = true;
//
//           Application app = apps.firstWhere(
//             (a) => a.packageName == pkg,
//             orElse: () => apps.first,
//           );
//
//           showOverlayPopup(app.appName); // added overlay
//
//           showNotification("Limit Finished", "App limit finished");
//
//           DeviceApps.openApp("com.android.launcher");
//
//           showLimitDialog(pkg);
//
//           saveLimits();
//         }
//       }
//     });
//   }
//
//   void showLimitDialog(String pkg) {
//     Application app = apps.firstWhere(
//       (a) => a.packageName == pkg,
//       orElse: () => apps.first,
//     );
//
//     int extend = 10;
//
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) {
//         return StatefulBuilder(
//           builder: (context, setModal) {
//             return AlertDialog(
//               title: Text("${app.appName} Limit Finished"),
//
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text("Do you want to extend usage time?"),
//
//                   const SizedBox(height: 10),
//
//                   DropdownButton<int>(
//                     value: extend,
//                     isExpanded: true,
//                     items: [5, 10, 15, 30]
//                         .map(
//                           (m) => DropdownMenuItem(
//                             value: m,
//                             child: Text("$m minutes"),
//                           ),
//                         )
//                         .toList(),
//                     onChanged: (v) {
//                       setModal(() => extend = v!);
//                     },
//                   ),
//                 ],
//               ),
//
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     showOverlayPopup(app.appName);
//
//                     Navigator.pop(context);
//                   },
//                   child: const Text("Close App"),
//                 ),
//
//                 ElevatedButton(
//                   onPressed: () {
//                     limits[pkg] = extend;
//                     startTimes[pkg] = DateTime.now().millisecondsSinceEpoch;
//
//                     paused[pkg] = false;
//
//                     saveLimits();
//
//                     Navigator.pop(context);
//                   },
//                   child: const Text("Extend Time"),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }
//
//   Future<void> loadApps() async {
//     apps = await DeviceApps.getInstalledApplications(
//       includeSystemApps: false,
//       includeAppIcons: true,
//     );
//
//     setState(() {});
//   }
//
//   void chooseLimit(String pkg, String name) {
//     int minutes = 30;
//
//     showDialog(
//       context: context,
//       builder: (_) {
//         return StatefulBuilder(
//           builder: (context, setModal) {
//             return AlertDialog(
//               title: Text("Set limit for $name"),
//
//               content: DropdownButton<int>(
//                 value: minutes,
//                 isExpanded: true,
//                 items: [1, 5, 10, 15, 30, 45, 60]
//                     .map(
//                       (m) =>
//                           DropdownMenuItem(value: m, child: Text("$m minutes")),
//                     )
//                     .toList(),
//                 onChanged: (v) {
//                   setModal(() => minutes = v!);
//                 },
//               ),
//
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   child: const Text("Cancel"),
//                 ),
//
//                 ElevatedButton(
//                   onPressed: () {
//                     limits[pkg] = minutes;
//
//                     startTimes[pkg] = DateTime.now().millisecondsSinceEpoch;
//
//                     paused[pkg] = false;
//
//                     saveLimits();
//
//                     showNotification(
//                       "Limit Started",
//                       "$minutes min limit started",
//                     );
//
//                     Navigator.pop(context);
//
//                     setState(() {});
//                   },
//                   child: const Text("Start"),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }
//
//   void pauseLimit(String pkg) {
//     paused[pkg] = true;
//     saveLimits();
//   }
//
//   void restartLimit(String pkg) {
//     startTimes[pkg] = DateTime.now().millisecondsSinceEpoch;
//
//     paused[pkg] = false;
//
//     saveLimits();
//   }
//
//   void endLimit(String pkg) {
//     limits.remove(pkg);
//     startTimes.remove(pkg);
//     paused.remove(pkg);
//
//     saveLimits();
//
//     showNotification("Limit Ended", "App limit removed");
//
//     setState(() {});
//   }
//
//   String remaining(String pkg) {
//     if (!limits.containsKey(pkg)) return "No limit";
//
//     if (paused[pkg] == true) return "Paused";
//
//     int start = startTimes[pkg] ?? 0;
//     int limit = limits[pkg] ?? 0;
//
//     int used = (DateTime.now().millisecondsSinceEpoch - start) ~/ 1000;
//
//     int remain = limit * 60 - used;
//
//     if (remain <= 0) return "Finished";
//
//     int m = remain ~/ 60;
//     int s = remain % 60;
//
//     return "$m m $s s";
//   }
//
//   void openPage(Application app) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => AppControlPage(
//           app: app,
//           remainingFunc: () => remaining(app.packageName),
//           ticker: ticker,
//           onSet: () => chooseLimit(app.packageName, app.appName),
//           onPause: () => pauseLimit(app.packageName),
//           onRestart: () => restartLimit(app.packageName),
//           onEnd: () => endLimit(app.packageName),
//         ),
//       ),
//     );
//   }
//
//   Widget card(Application app) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//
//       child: ListTile(
//         onTap: () => openPage(app),
//
//         leading: app is ApplicationWithIcon
//             ? Image.memory(app.icon, width: 36)
//             : const Icon(Icons.apps, size: 36),
//
//         title: Text(app.appName),
//
//         subtitle: ValueListenableBuilder(
//           valueListenable: ticker,
//           builder: (_, __, ___) {
//             return Text(remaining(app.packageName));
//           },
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Digital Detox"), centerTitle: true),
//
//       body: apps.isEmpty
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: apps.length,
//               itemBuilder: (c, i) => card(apps[i]),
//             ),
//     );
//   }
// }
//
// class AppControlPage extends StatelessWidget {
//   final Application app;
//   final String Function() remainingFunc;
//   final ValueNotifier<int> ticker;
//
//   final VoidCallback onSet;
//   final VoidCallback onPause;
//   final VoidCallback onRestart;
//   final VoidCallback onEnd;
//
//   const AppControlPage({
//     super.key,
//     required this.app,
//     required this.remainingFunc,
//     required this.ticker,
//     required this.onSet,
//     required this.onPause,
//     required this.onRestart,
//     required this.onEnd,
//   });
//
//   Widget actionButton(String text, IconData icon, VoidCallback onTap) {
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton.icon(
//         icon: Icon(icon),
//         onPressed: onTap,
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 14),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//         label: Text(text),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(app.appName)),
//
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//
//         child: Column(
//           children: [
//             Card(
//               elevation: 3,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//
//                 child: Column(
//                   children: [
//                     if (app is ApplicationWithIcon)
//                       Image.memory(
//                         (app as ApplicationWithIcon).icon,
//                         height: 70,
//                       ),
//
//                     const SizedBox(height: 12),
//
//                     const Text(
//                       "Remaining Time",
//                       style: TextStyle(fontSize: 16),
//                     ),
//
//                     const SizedBox(height: 6),
//
//                     ValueListenableBuilder(
//                       valueListenable: ticker,
//                       builder: (_, __, ___) {
//                         return Text(
//                           remainingFunc(),
//                           style: const TextStyle(
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 30),
//
//             actionButton("Set Limit", Icons.timer, onSet),
//             const SizedBox(height: 10),
//
//             actionButton("Pause", Icons.pause, onPause),
//             const SizedBox(height: 10),
//
//             actionButton("Restart", Icons.refresh, onRestart),
//             const SizedBox(height: 10),
//
//             actionButton("End Limit", Icons.stop, onEnd),
//
//             const SizedBox(height: 20),
//
//             actionButton("Open App", Icons.open_in_new, () {
//               DeviceApps.openApp(app.packageName);
//             }),
//
//             const SizedBox(height: 10),
//
//             actionButton("App Settings", Icons.settings, () {
//               DeviceApps.openAppSettings(app.packageName);
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';

/// 🔥 OVERLAY ENTRY POINT
@pragma("vm:entry-point")
void overlayMain() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: OverlayScreen(),
  ));
}

/// 🔥 OVERLAY UI
class OverlayScreen extends StatefulWidget {
  const OverlayScreen({super.key});

  @override
  State<OverlayScreen> createState() => _OverlayScreenState();
}

class _OverlayScreenState extends State<OverlayScreen> {
  String appName = "App";

  @override
  void initState() {
    super.initState();

    FlutterOverlayWindow.overlayListener.listen((event) {
      if (event != null && event is String) {
        setState(() {
          appName = event;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "$appName Limit Finished",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text("Do you want to continue?"),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  FlutterOverlayWindow.closeOverlay();
                },
                child: const Text("Close App"),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  FlutterOverlayWindow.closeOverlay();
                },
                child: const Text("Extend Time"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  List<Application> apps = [];

  Map<String, int> limits = {};
  Map<String, int> startTimes = {};
  Map<String, bool> paused = {};

  Timer? timer;

  final ValueNotifier<int> ticker = ValueNotifier(0);

  final FlutterLocalNotificationsPlugin notifications =
  FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    checkOverlayPermission();
    initNotification();
    loadApps();
    loadLimits();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    ticker.dispose();
    super.dispose();
  }

  Future<void> checkOverlayPermission() async {
    bool? granted = await FlutterOverlayWindow.isPermissionGranted();
    if (granted != true) {
      await FlutterOverlayWindow.requestPermission();
    }
  }

  /// 🔥 UPDATED OVERLAY FUNCTION
  Future<void> showOverlayPopup(String appName) async {
    await FlutterOverlayWindow.showOverlay(
      height: 300,
      width: 350,
      alignment: OverlayAlignment.center,
      enableDrag: false,
    );

    await Future.delayed(const Duration(milliseconds: 300));

    FlutterOverlayWindow.shareData(appName);
  }

  void initNotification() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await notifications.initialize(settings);
  }

  Future showNotification(String title, String body) async {
    const android = AndroidNotificationDetails(
      "limit_channel",
      "App Limit",
      importance: Importance.max,
      priority: Priority.high,
    );

    const details = NotificationDetails(android: android);

    await notifications.show(0, title, body, details);
  }

  Future saveLimits() async {
    final prefs = await SharedPreferences.getInstance();

    prefs.setString("limits", jsonEncode(limits));
    prefs.setString("startTimes", jsonEncode(startTimes));
    prefs.setString("paused", jsonEncode(paused));
  }

  Future loadLimits() async {
    final prefs = await SharedPreferences.getInstance();

    final l = prefs.getString("limits");
    final s = prefs.getString("startTimes");
    final p = prefs.getString("paused");

    if (l != null) limits = Map<String, int>.from(jsonDecode(l));
    if (s != null) startTimes = Map<String, int>.from(jsonDecode(s));
    if (p != null) paused = Map<String, bool>.from(jsonDecode(p));

    setState(() {});
  }

  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      ticker.value++;

      for (String pkg in limits.keys) {
        if (paused[pkg] == true) continue;

        int start = startTimes[pkg] ?? 0;
        int limit = limits[pkg] ?? 0;

        int used = (DateTime.now().millisecondsSinceEpoch - start) ~/ 1000;

        if (used >= limit * 60) {
          paused[pkg] = true;

          Application app = apps.firstWhere(
                (a) => a.packageName == pkg,
            orElse: () => apps.first,
          );

          /// 🔥 FIRST OVERLAY (MAIN POPUP)
          showOverlayPopup(app.appName);

          /// 🔔 Notification
          showNotification("Limit Finished", app.appName);

          /// 📱 Close app
          DeviceApps.openApp("com.android.launcher");

          /// (optional backup dialog)
          if (mounted) {
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) showLimitDialog(pkg);
            });
          }

          saveLimits();
        }
      }
    });
  }

  // 🔻 BELOW CODE SAME (UNCHANGED)

  void showLimitDialog(String pkg) {
    Application app = apps.firstWhere(
          (a) => a.packageName == pkg,
      orElse: () => apps.first,
    );

    int extend = 10;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModal) {
            return AlertDialog(
              title: Text("${app.appName} Limit Finished"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Do you want to extend usage time?"),
                  const SizedBox(height: 10),
                  DropdownButton<int>(
                    value: extend,
                    isExpanded: true,
                    items: [5, 10, 15, 30]
                        .map((m) => DropdownMenuItem(
                      value: m,
                      child: Text("$m minutes"),
                    ))
                        .toList(),
                    onChanged: (v) {
                      setModal(() => extend = v!);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Close App"),
                ),
                ElevatedButton(
                  onPressed: () {
                    limits[pkg] = extend;
                    startTimes[pkg] =
                        DateTime.now().millisecondsSinceEpoch;
                    paused[pkg] = false;
                    saveLimits();
                    Navigator.pop(context);
                  },
                  child: const Text("Extend Time"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> loadApps() async {
    apps = await DeviceApps.getInstalledApplications(
      includeSystemApps: false,
      includeAppIcons: true,
    );
    setState(() {});
  }

  void chooseLimit(String pkg, String name) {
    int minutes = 30;

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModal) {
            return AlertDialog(
              title: Text("Set limit for $name"),
              content: DropdownButton<int>(
                value: minutes,
                isExpanded: true,
                items: [1, 5, 10, 15, 30, 45, 60]
                    .map((m) =>
                    DropdownMenuItem(value: m, child: Text("$m minutes")))
                    .toList(),
                onChanged: (v) {
                  setModal(() => minutes = v!);
                },
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    limits[pkg] = minutes;
                    startTimes[pkg] =
                        DateTime.now().millisecondsSinceEpoch;
                    paused[pkg] = false;
                    saveLimits();
                    showNotification(
                        "Limit Started", "$minutes min limit started");
                    Navigator.pop(context);
                    setState(() {});
                  },
                  child: const Text("Start"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void pauseLimit(String pkg) {
    paused[pkg] = true;
    saveLimits();
  }

  void restartLimit(String pkg) {
    startTimes[pkg] = DateTime.now().millisecondsSinceEpoch;
    paused[pkg] = false;
    saveLimits();
  }

  void endLimit(String pkg) {
    limits.remove(pkg);
    startTimes.remove(pkg);
    paused.remove(pkg);
    saveLimits();
    showNotification("Limit Ended", "App limit removed");
    setState(() {});
  }

  String remaining(String pkg) {
    if (!limits.containsKey(pkg)) return "No limit";
    if (paused[pkg] == true) return "Paused";

    int start = startTimes[pkg] ?? 0;
    int limit = limits[pkg] ?? 0;

    int used = (DateTime.now().millisecondsSinceEpoch - start) ~/ 1000;
    int remain = limit * 60 - used;

    if (remain <= 0) return "Finished";

    int m = remain ~/ 60;
    int s = remain % 60;

    return "$m m $s s";
  }

  void openPage(Application app) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AppControlPage(
          app: app,
          remainingFunc: () => remaining(app.packageName),
          ticker: ticker,
          onSet: () => chooseLimit(app.packageName, app.appName),
          onPause: () => pauseLimit(app.packageName),
          onRestart: () => restartLimit(app.packageName),
          onEnd: () => endLimit(app.packageName),
        ),
      ),
    );
  }

  Widget card(Application app) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: ListTile(
        onTap: () => openPage(app),
        leading: app is ApplicationWithIcon
            ? Image.memory(app.icon, width: 36)
            : const Icon(Icons.apps, size: 36),
        title: Text(app.appName),
        subtitle: ValueListenableBuilder(
          valueListenable: ticker,
          builder: (_, __, ___) {
            return Text(remaining(app.packageName));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Digital Detox"), centerTitle: true),
      body: apps.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: apps.length,
        itemBuilder: (c, i) => card(apps[i]),
      ),
    );
  }
}
class AppControlPage extends StatelessWidget {
  final Application app;
  final String Function() remainingFunc;
  final ValueNotifier<int> ticker;

  final VoidCallback onSet;
  final VoidCallback onPause;
  final VoidCallback onRestart;
  final VoidCallback onEnd;

  const AppControlPage({
    super.key,
    required this.app,
    required this.remainingFunc,
    required this.ticker,
    required this.onSet,
    required this.onPause,
    required this.onRestart,
    required this.onEnd,
  });

  Widget actionButton(String text, IconData icon, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Icon(icon),
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        label: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(app.appName)),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    if (app is ApplicationWithIcon)
                      Image.memory(
                        (app as ApplicationWithIcon).icon,
                        height: 70,
                      ),

                    const SizedBox(height: 12),

                    const Text(
                      "Remaining Time",
                      style: TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 6),

                    ValueListenableBuilder(
                      valueListenable: ticker,
                      builder: (_, __, ___) {
                        return Text(
                          remainingFunc(),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            actionButton("Set Limit", Icons.timer, onSet),
            const SizedBox(height: 10),

            actionButton("Pause", Icons.pause, onPause),
            const SizedBox(height: 10),

            actionButton("Restart", Icons.refresh, onRestart),
            const SizedBox(height: 10),

            actionButton("End Limit", Icons.stop, onEnd),

            const SizedBox(height: 20),

            actionButton("Open App", Icons.open_in_new, () {
              DeviceApps.openApp(app.packageName);
            }),

            const SizedBox(height: 10),

            actionButton("App Settings", Icons.settings, () {
              DeviceApps.openAppSettings(app.packageName);
            }),
          ],
        ),
      ),
    );
  }
}