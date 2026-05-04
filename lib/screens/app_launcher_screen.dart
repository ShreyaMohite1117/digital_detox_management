// import 'dart:typed_data';
// import 'dart:io';
// import 'package:android_intent_plus/flag.dart';
// import 'package:flutter/material.dart';
// import 'package:device_apps/device_apps.dart';
// import 'package:android_intent_plus/android_intent.dart';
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
//     _loadApps();
//   }
//
//   Future<void> _loadApps() async {
//     final result = await DeviceApps.getInstalledApplications(
//       includeSystemApps: false,
//       includeAppIcons: true,
//     );
//
//     setState(() {
//       apps = result;
//       loading = false;
//     });
//   }
//
//   /// Opens Usage Access / Digital Wellbeing permission screen
//   Future<void> openUsageAccessSettings(BuildContext context) async {
//     if (!Platform.isAndroid) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Only available on Android")),
//       );
//       return;
//     }
//
//     try {
//       // ✅ Stock Android (Pixel, Android One)
//       const intent = AndroidIntent(
//         action: 'android.settings.USAGE_ACCESS_SETTINGS',
//         flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
//       );
//       await intent.launch();
//     } catch (e) {
//       try {
//         // ✅ Fallback for Samsung / Xiaomi / Realme / Oppo
//         const fallbackIntent = AndroidIntent(
//           action: 'android.settings.SETTINGS',
//           flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
//         );
//         await fallbackIntent.launch();
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text(
//               "Go to: Settings → Privacy → Usage Access",
//             ),
//           ),
//         );
//       } catch (_) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text("Unable to open settings"),
//           ),
//         );
//       }
//     }
//   }
//
//   /// Debug button to verify intents work
//   Future<void> openGeneralSettings() async {
//     const intent = AndroidIntent(
//       action: 'android.settings.SETTINGS',
//       flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
//     );
//     await intent.launch();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("All Apps")),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//         children: [
//           // 🔧 DEBUG BUTTON (REMOVE AFTER TESTING)
//           Padding(
//             padding: const EdgeInsets.all(8),
//             child: ElevatedButton(
//               onPressed: openGeneralSettings,
//               child: const Text("TEST: Open Settings"),
//             ),
//           ),
//
//           Expanded(
//             child: ListView.builder(
//               itemCount: apps.length,
//               itemBuilder: (context, index) {
//                 final app = apps[index] as ApplicationWithIcon;
//                 Uint8List icon = app.icon;
//
//                 return ListTile(
//                   leading: Image.memory(icon, width: 40),
//                   title: Text(app.appName),
//                   onTap: () async {
//                     await openUsageAccessSettings(context);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import '../dashboard/app_dashboard_screen.dart';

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
    final result = await DeviceApps.getInstalledApplications(
      includeSystemApps: false,
      includeAppIcons: true,
    );
    setState(() {
      apps = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Installed Apps")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: apps.length,
        itemBuilder: (context, index) {
          final app = apps[index] as ApplicationWithIcon;

          return ListTile(
            leading: Image.memory(app.icon, width: 40),
            title: Text(app.appName),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AppDashboardScreen(
                    appName: app.appName,
                    packageName: app.packageName,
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