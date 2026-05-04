// // import 'package:flutter/material.dart';
// // import 'package:device_apps/device_apps.dart';
// // import '../models/app_limit.dart';
// // import '../services/app_limit_service.dart';
// // import '../services/usage_limit_checker.dart';
// //
// // class AppLimitScreen extends StatefulWidget {
// //   const AppLimitScreen({super.key});
// //
// //   @override
// //   State<AppLimitScreen> createState() => _AppLimitScreenState();
// // }
// //
// // class _AppLimitScreenState extends State<AppLimitScreen> {
// //   List<AppLimit> limits = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadLimits();
// //   }
// //
// //   Future<void> loadLimits() async {
// //     limits = await AppLimitService.getLimits();
// //     setState(() {});
// //   }
// //
// //   Future<void> addLimit() async {
// //     final apps = await DeviceApps.getInstalledApplications(
// //       includeSystemApps: false,
// //       includeAppIcons: true,
// //     );
// //
// //     final app = await showModalBottomSheet(
// //       context: context,
// //       builder: (_) => ListView(
// //         children: apps.whereType<ApplicationWithIcon>().map((a) {
// //           return ListTile(
// //             leading: Image.memory(a.icon, width: 40),
// //             title: Text(a.appName),
// //             onTap: () => Navigator.pop(context, a),
// //           );
// //         }).toList(),
// //       ),
// //     );
// //
// //     if (app == null) return;
// //
// //     final controller = TextEditingController();
// //
// //     final minutes = await showDialog<int>(
// //       context: context,
// //       builder: (_) => AlertDialog(
// //         title: Text("Set limit for ${app.appName}"),
// //         content: TextField(
// //           controller: controller,
// //           keyboardType: TextInputType.number,
// //           decoration: const InputDecoration(
// //             hintText: "Minutes per day",
// //           ),
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () =>
// //                 Navigator.pop(context, int.parse(controller.text)),
// //             child: const Text("SAVE"),
// //           ),
// //         ],
// //       ),
// //     );
// //
// //     if (minutes == null) return;
// //
// //     await AppLimitService.saveLimit(
// //       AppLimit(
// //         packageName: app.packageName,
// //         appName: app.appName,
// //         limitMinutes: minutes,
// //       ),
// //     );
// //
// //     await loadLimits();
// //     await UsageLimitChecker.checkLimits(); // 🔥 CHECK IMMEDIATELY
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Usage Limits")),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: addLimit,
// //         child: const Icon(Icons.add),
// //       ),
// //       body: limits.isEmpty
// //           ? const Center(child: Text("No limits set"))
// //           : ListView(
// //         children: limits.map((l) {
// //           return Card(
// //             child: ListTile(
// //               title: Text(l.appName),
// //               trailing: Text("${l.limitMinutes} min"),
// //             ),
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
//
// class AppLimitsScreen extends StatelessWidget {
//   const AppLimitsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("App Limits")),
//       body: const Center(
//         child: Text(
//           "All app limits will be shown here",
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import '../services/limit_store.dart';

class AppLimitsScreen extends StatefulWidget {
  const AppLimitsScreen({super.key});

  @override
  State<AppLimitsScreen> createState() => _AppLimitsScreenState();
}

class _AppLimitsScreenState extends State<AppLimitsScreen> {
  Map<String, int> limits = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadLimits();
  }

  Future<void> _loadLimits() async {
    final data = await LimitStore.getLimits();
    setState(() {
      limits = data;
      loading = false;
    });
  }

  Future<void> _deleteLimit(String packageName) async {
    await LimitStore.deleteLimit(packageName);
    _loadLimits();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App Limits")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : limits.isEmpty
          ? const Center(
        child: Text(
          "No app limits set",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView(
        padding: const EdgeInsets.all(12),
        children: limits.entries.map((entry) {
          return FutureBuilder<Application?>(
            future: DeviceApps.getApp(entry.key, true),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox();
              }

              final app = snapshot.data as ApplicationWithIcon;

              return Card(
                child: ListTile(
                  leading: Image.memory(
                    app.icon,
                    width: 40,
                    height: 40,
                  ),
                  title: Text(app.appName),
                  subtitle:
                  Text("Limit: ${entry.value} minutes"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete,
                        color: Colors.red),
                    onPressed: () =>
                        _deleteLimit(entry.key),
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}