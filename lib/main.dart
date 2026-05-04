//
// import 'dart:typed_data';
// import 'package:digital_detox_management/services/notification_service.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:device_apps/device_apps.dart';
//
// import 'firebase_options.dart';
// import 'onboarding/onboarding_screen.dart';
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await NotificationService.init();
//   if (kIsWeb) {
//     await Firebase.initializeApp(options: DefaultFirebaseOptions.web);
//   } else {
//     await Firebase.initializeApp();
//   }
//
//   runApp(const DigitalDetoxApp());
// }
//
//
// class DigitalDetoxApp extends StatelessWidget {
//   const DigitalDetoxApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Digital Detox',
//       theme: ThemeData(
//         primarySwatch: Colors.deepPurple,
//       ),
//       home: const OnboardingScreen(),
//     );
//   }
// }
//
// class AppLauncherScreen extends StatefulWidget {
//   const AppLauncherScreen({super.key});
//
//   @override
//   State<AppLauncherScreen> createState() => _AppLauncherScreenState();
// }
//
// class _AppLauncherScreenState extends State<AppLauncherScreen> {
//   List<Application> apps = [];
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     loadApps();
//   }
//
//   Future<void> loadApps() async {
//     final installedApps = await DeviceApps.getInstalledApplications(
//       includeSystemApps: false,
//       includeAppIcons: true,
//     );
//
//     setState(() {
//       apps = installedApps;
//       loading = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Select App'),
//         centerTitle: true,
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         itemCount: apps.length,
//         itemBuilder: (context, index) {
//           final app = apps[index] as ApplicationWithIcon;
//           Uint8List icon = app.icon;
//
//           return Card(
//             margin: const EdgeInsets.symmetric(
//                 horizontal: 12, vertical: 6),
//             child: ListTile(
//               leading: Image.memory(
//                 icon,
//                 width: 40,
//                 height: 40,
//               ),
//               title: Text(
//                 app.appName,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//               onTap: () {
//                 DeviceApps.openApp(app.packageName);
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'dart:typed_data';
import 'package:digital_detox_management/services/notification_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';

import 'firebase_options.dart';
import 'onboarding/onboarding_screen.dart';

// NEW IMPORTS FOR USAGE FEATURES
import 'screens/focus_mode_screen.dart';
import 'screens/usage_analytics_screen.dart';
import 'screens/streak_screen.dart';
import 'screens/ai_suggestion_screen.dart';
import 'screens/break_reminder_screen.dart';
import 'screens/emergency_unlock_screen.dart';
import 'screens/bedtime_lock_screen.dart';
import 'screens/focus_score_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();

  if (kIsWeb) {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.web);
  } else {
    await Firebase.initializeApp();
  }

  runApp(const DigitalDetoxApp());
}

class DigitalDetoxApp extends StatelessWidget {
  const DigitalDetoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Detox',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),

      // YOUR ORIGINAL HOME (UNCHANGED)
      home: const OnboardingScreen(),

      // ADDED ROUTES (for UsageScreen navigation)
      routes: {

        //"/focus": (context) => const FocusModeScreen(),

       // "/analytics": (context) => const UsageAnalyticsScreen(),

       // "/streak": (context) => const StreakScreen(),

        //"/ai": (context) => const AISuggestionScreen(),

        //"/break": (context) => const BreakReminderScreen(),

       // "/unlock": (context) => const EmergencyUnlockScreen(),

       // "/bedtime": (context) => const BedtimeLockScreen(),

        "/score": (context) => const DetoxScoreScreen(),


      },
    );
  }
}

class AppLauncherScreen extends StatefulWidget {
  const AppLauncherScreen({super.key});

  @override
  State<AppLauncherScreen> createState() => _AppLauncherScreenState();
}

class _AppLauncherScreenState extends State<AppLauncherScreen> {
  List<Application> apps = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadApps();
  }

  Future<void> loadApps() async {
    final installedApps = await DeviceApps.getInstalledApplications(
      includeSystemApps: false,
      includeAppIcons: true,
    );

    setState(() {
      apps = installedApps;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select App'),
        centerTitle: true,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: apps.length,
        itemBuilder: (context, index) {
          final app = apps[index] as ApplicationWithIcon;
          Uint8List icon = app.icon;

          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.memory(
                icon,
                width: 40,
                height: 40,
              ),
              title: Text(
                app.appName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing:
              const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                DeviceApps.openApp(app.packageName);
              },
            ),
          );
        },
      ),
    );
  }
}