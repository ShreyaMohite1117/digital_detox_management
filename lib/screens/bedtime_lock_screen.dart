// // import 'package:flutter/material.dart';
// //
// // class BedtimeLockScreen extends StatelessWidget {
// //   const BedtimeLockScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Bedtime Lock")),
// //
// //       body: Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: const [
// //
// //             Text(
// //               "Apps will be locked from\n10:30 PM - 7:00 AM",
// //               textAlign: TextAlign.center,
// //               style: TextStyle(fontSize:20),
// //             ),
// //
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class BedtimeLockScreen extends StatefulWidget {
//   const BedtimeLockScreen({super.key});
//
//   @override
//   State<BedtimeLockScreen> createState() => _BedtimeLockScreenState();
// }
//
// class _BedtimeLockScreenState extends State<BedtimeLockScreen> {
//   bool isEnabled = false;
//
//   TimeOfDay startTime = const TimeOfDay(hour: 22, minute: 30);
//   TimeOfDay endTime = const TimeOfDay(hour: 7, minute: 0);
//
//   Timer? timer;
//
//   @override
//   void initState() {
//     super.initState();
//     loadData();
//     startChecker();
//   }
//
//   @override
//   void dispose() {
//     timer?.cancel();
//     super.dispose();
//   }
//
//   /// 🔥 LOAD DATA
//   Future<void> loadData() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     setState(() {
//       isEnabled = prefs.getBool("bed_enabled") ?? false;
//
//       startTime = TimeOfDay(
//         hour: prefs.getInt("start_h") ?? 22,
//         minute: prefs.getInt("start_m") ?? 30,
//       );
//
//       endTime = TimeOfDay(
//         hour: prefs.getInt("end_h") ?? 7,
//         minute: prefs.getInt("end_m") ?? 0,
//       );
//     });
//   }
//
//   /// 🔥 SAVE DATA
//   Future<void> saveData() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     await prefs.setBool("bed_enabled", isEnabled);
//
//     await prefs.setInt("start_h", startTime.hour);
//     await prefs.setInt("start_m", startTime.minute);
//
//     await prefs.setInt("end_h", endTime.hour);
//     await prefs.setInt("end_m", endTime.minute);
//   }
//
//   /// 🔥 CHECK TIME LOGIC
//   bool isBedtimeNow() {
//     final now = TimeOfDay.now();
//
//     int nowMin = now.hour * 60 + now.minute;
//     int startMin = startTime.hour * 60 + startTime.minute;
//     int endMin = endTime.hour * 60 + endTime.minute;
//
//     if (startMin > endMin) {
//       // overnight case (10 PM → 7 AM)
//       return nowMin >= startMin || nowMin <= endMin;
//     } else {
//       return nowMin >= startMin && nowMin <= endMin;
//     }
//   }
//
//   /// 🔥 TIMER CHECK
//   void startChecker() {
//     timer = Timer.periodic(const Duration(seconds: 2), (t) {
//       if (!isEnabled) return;
//
//       if (isBedtimeNow()) {
//         showLockScreen();
//       }
//     });
//   }
//
//   /// 🔥 LOCK SCREEN
//   void showLockScreen() {
//     if (!mounted) return;
//
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const LockScreen(),
//       ),
//     );
//   }
//
//   /// TIME PICKER
//   Future<void> pickTime(bool isStart) async {
//     TimeOfDay initial = isStart ? startTime : endTime;
//
//     final picked = await showTimePicker(
//       context: context,
//       initialTime: initial,
//     );
//
//     if (picked != null) {
//       setState(() {
//         if (isStart) {
//           startTime = picked;
//         } else {
//           endTime = picked;
//         }
//       });
//       saveData();
//     }
//   }
//
//   String format(TimeOfDay t) {
//     final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
//     final minute = t.minute.toString().padLeft(2, '0');
//     final period = t.period == DayPeriod.am ? "AM" : "PM";
//     return "$hour:$minute $period";
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Bedtime Lock")),
//
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//
//         child: Column(
//           children: [
//
//             /// ENABLE SWITCH
//             SwitchListTile(
//               title: const Text("Enable Bedtime Lock"),
//               value: isEnabled,
//               onChanged: (v) {
//                 setState(() => isEnabled = v);
//                 saveData();
//               },
//             ),
//
//             const SizedBox(height: 20),
//
//             /// START TIME
//             ListTile(
//               title: const Text("Start Time"),
//               subtitle: Text(format(startTime)),
//               trailing: const Icon(Icons.access_time),
//               onTap: () => pickTime(true),
//             ),
//
//             /// END TIME
//             ListTile(
//               title: const Text("End Time"),
//               subtitle: Text(format(endTime)),
//               trailing: const Icon(Icons.access_time),
//               onTap: () => pickTime(false),
//             ),
//
//             const SizedBox(height: 30),
//
//             Text(
//               isEnabled
//                   ? "Active: ${format(startTime)} - ${format(endTime)}"
//                   : "Bedtime OFF",
//               style: const TextStyle(fontSize: 18),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// 🔥 FULL SCREEN LOCK PAGE
// class LockScreen extends StatelessWidget {
//   const LockScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//
//             const Icon(Icons.nightlight, size: 80, color: Colors.white),
//
//             const SizedBox(height: 20),
//
//             const Text(
//               "Sleep Time 😴",
//               style: TextStyle(color: Colors.white, fontSize: 26),
//             ),
//
//             const SizedBox(height: 10),
//
//             const Text(
//               "Apps are locked during bedtime",
//               style: TextStyle(color: Colors.white70),
//             ),
//
//             const SizedBox(height: 30),
//
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("Exit (Not Recommended)"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class BedtimeLockScreen extends StatefulWidget {
  const BedtimeLockScreen({super.key});

  @override
  State<BedtimeLockScreen> createState() => _BedtimeLockScreenState();
}

class _BedtimeLockScreenState extends State<BedtimeLockScreen> {
  bool isEnabled = false;

  TimeOfDay startTime = const TimeOfDay(hour: 22, minute: 30);
  TimeOfDay endTime = const TimeOfDay(hour: 7, minute: 0);

  Timer? timer;

  bool isLocked = false;

  final FlutterLocalNotificationsPlugin notifications =
  FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    initNotification();
    loadData();
    startChecker();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  /// 🔔 NOTIFICATION INIT
  void initNotification() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await notifications.initialize(settings);
  }

  Future showNotification(String title, String body) async {
    const android = AndroidNotificationDetails(
      "bedtime",
      "Bedtime Alerts",
      importance: Importance.max,
      priority: Priority.high,
    );

    const details = NotificationDetails(android: android);

    await notifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
    );
  }

  /// LOAD DATA
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      isEnabled = prefs.getBool("bed_enabled") ?? false;

      startTime = TimeOfDay(
        hour: prefs.getInt("start_h") ?? 22,
        minute: prefs.getInt("start_m") ?? 30,
      );

      endTime = TimeOfDay(
        hour: prefs.getInt("end_h") ?? 7,
        minute: prefs.getInt("end_m") ?? 0,
      );
    });
  }

  /// SAVE DATA
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("bed_enabled", isEnabled);
    await prefs.setInt("start_h", startTime.hour);
    await prefs.setInt("start_m", startTime.minute);
    await prefs.setInt("end_h", endTime.hour);
    await prefs.setInt("end_m", endTime.minute);
  }

  /// TIME CHECK
  bool isBedtimeNow() {
    final now = TimeOfDay.now();

    int nowMin = now.hour * 60 + now.minute;
    int startMin = startTime.hour * 60 + startTime.minute;
    int endMin = endTime.hour * 60 + endTime.minute;

    if (startMin > endMin) {
      return nowMin >= startMin || nowMin <= endMin;
    } else {
      return nowMin >= startMin && nowMin <= endMin;
    }
  }

  /// 🔥 MAIN LOGIC
  void startChecker() {
    timer = Timer.periodic(const Duration(seconds: 2), (t) {
      if (!isEnabled) return;

      bool nowBed = isBedtimeNow();

      /// 🟢 BEDTIME START
      if (nowBed && !isLocked) {
        isLocked = true;

        showNotification("Bedtime Started 😴", "Apps are now locked");

        showLockScreen();
      }

      /// 🔴 BEDTIME END
      if (!nowBed && isLocked) {
        isLocked = false;

        showNotification("Bedtime Ended ☀️", "You can use apps now");
      }

      /// 🔥 FORCE LOCK (bar bar push karega)
      if (nowBed && isLocked) {
        showLockScreen();
      }
    });
  }

  /// LOCK SCREEN
  void showLockScreen() {
    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LockScreen(),
      ),
    );
  }

  /// TIME PICKER
  Future<void> pickTime(bool isStart) async {
    TimeOfDay initial = isStart ? startTime : endTime;

    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          startTime = picked;
        } else {
          endTime = picked;
        }
      });
      saveData();
    }
  }

  String format(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final minute = t.minute.toString().padLeft(2, '0');
    final period = t.period == DayPeriod.am ? "AM" : "PM";
    return "$hour:$minute $period";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bedtime Lock")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            SwitchListTile(
              title: const Text("Enable Bedtime Lock"),
              value: isEnabled,
              onChanged: (v) {
                setState(() => isEnabled = v);
                saveData();
              },
            ),

            const SizedBox(height: 20),

            ListTile(
              title: const Text("Start Time"),
              subtitle: Text(format(startTime)),
              trailing: const Icon(Icons.access_time),
              onTap: () => pickTime(true),
            ),

            ListTile(
              title: const Text("End Time"),
              subtitle: Text(format(endTime)),
              trailing: const Icon(Icons.access_time),
              onTap: () => pickTime(false),
            ),

            const SizedBox(height: 30),

            Text(
              isEnabled
                  ? "Active: ${format(startTime)} - ${format(endTime)}"
                  : "Bedtime OFF",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔒 LOCK SCREEN
class LockScreen extends StatelessWidget {
  const LockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(Icons.nightlight, size: 80, color: Colors.white),

            const SizedBox(height: 20),

            const Text(
              "Sleep Time 😴",
              style: TextStyle(color: Colors.white, fontSize: 26),
            ),

            const SizedBox(height: 10),

            const Text(
              "Apps are locked during bedtime",
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Exit"),
            ),
          ],
        ),
      ),
    );
  }
}