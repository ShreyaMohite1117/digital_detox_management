import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouriteAppsScreen extends StatefulWidget {
  const FavouriteAppsScreen({super.key});

  @override
  State<FavouriteAppsScreen> createState() =>
      _FavouriteAppsScreenState();
}

class _FavouriteAppsScreenState extends State<FavouriteAppsScreen> {
  List<ApplicationWithIcon> favApps = [];
  List<ApplicationWithIcon> filteredApps = [];
  bool loading = true;

  final TextEditingController searchController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    loadFavouriteApps();
    searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredApps = favApps
          .where((app) =>
          app.appName.toLowerCase().contains(query))
          .toList();
    });
  }

  Future<void> loadFavouriteApps() async {
    final prefs = await SharedPreferences.getInstance();
    final pinned =
        prefs.getStringList('pinned_apps') ?? [];

    if (pinned.isEmpty) {
      setState(() {
        favApps = [];
        filteredApps = [];
        loading = false;
      });
      return;
    }

    final allApps =
    await DeviceApps.getInstalledApplications(
      includeSystemApps: false,
      includeAppIcons: true,
    );

    final apps = allApps
        .whereType<ApplicationWithIcon>()
        .where(
          (app) => pinned.contains(app.packageName),
    )
        .toList();

    setState(() {
      favApps = apps;
      filteredApps = apps;
      loading = false;
    });
  }

  /// 🔥 DELETE / UNPIN APP
  Future<void> _deleteApp(String packageName) async {
    final prefs = await SharedPreferences.getInstance();
    final pinned =
        prefs.getStringList('pinned_apps') ?? [];

    pinned.remove(packageName);
    await prefs.setStringList('pinned_apps', pinned);

    loadFavouriteApps(); // refresh list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favourite Apps"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search apps...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : filteredApps.isEmpty
          ? const Center(
        child: Text("No pinned apps"),
      )
          : ListView.builder(
        itemCount: filteredApps.length,
        itemBuilder: (_, i) {
          final app = filteredApps[i];
          return Card(
            margin: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.memory(
                app.icon,
                width: 40,
                height: 40,
              ),
              title: Text(app.appName),
              trailing: IconButton(
                icon: const Icon(Icons.delete,
                    color: Colors.red),
                onPressed: () =>
                    _deleteApp(app.packageName),
              ),
            ),
          );
        },
      ),
    );
  }
}