import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HideAppsScreen extends StatefulWidget {
  const HideAppsScreen({super.key});

  @override
  State<HideAppsScreen> createState() =>
      _HideAppsScreenState();
}

class _HideAppsScreenState extends State<HideAppsScreen> {
  List<ApplicationWithIcon> apps = [];
  Set<String> hiddenApps = {};

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    hiddenApps =
        prefs.getStringList('hidden_apps')?.toSet() ??
            {};

    final installed =
    await DeviceApps.getInstalledApplications(
      includeSystemApps: false,
      includeAppIcons: true,
    );

    setState(() {
      apps = installed.cast<ApplicationWithIcon>();
    });
  }

  Future<void> toggleHide(String pkg) async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      hiddenApps.contains(pkg)
          ? hiddenApps.remove(pkg)
          : hiddenApps.add(pkg);
    });

    await prefs.setStringList(
        'hidden_apps', hiddenApps.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hide Apps")),
      body: ListView.builder(
        itemCount: apps.length,
        itemBuilder: (_, i) {
          final app = apps[i];
          final hidden =
          hiddenApps.contains(app.packageName);

          return ListTile(
            leading: Image.memory(
              app.icon,
              width: 40,
              height: 40,
            ),
            title: Text(app.appName),
            trailing: Switch(
              value: hidden,
              onChanged: (_) =>
                  toggleHide(app.packageName),
            ),
          );
        },
      ),
    );
  }
}