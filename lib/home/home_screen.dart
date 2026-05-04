import 'package:flutter/material.dart';
import 'package:device_apps/device_apps.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/app_limit_screen.dart';
import '../screens/favourite_apps_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/reminder_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/usage_report_screen.dart';
import '../screens/usage_screen.dart';
import '../utils/notification_permission.dart';
import '../auth/login_screen.dart';
import '../dashboard/app_dashboard_screen.dart';
import '../screens/usage_notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  int currentIndex = 0;

  List<ApplicationWithIcon> apps = [];
  List<ApplicationWithIcon> filteredApps = [];
  Set<String> pinnedApps = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationPermission.showPermissionDialog(context);
    });

    loadPinnedApps().then((_) => loadApps());
    searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadPinnedApps() async {
    final prefs = await SharedPreferences.getInstance();
    pinnedApps = prefs.getStringList('pinned_apps')?.toSet() ?? {};
  }

  Future<void> loadApps() async {
    final result = await DeviceApps.getInstalledApplications(
      includeSystemApps: false,
      includeAppIcons: true,
    );

    final list = result.cast<ApplicationWithIcon>();

    list.sort((a, b) {
      final aPinned = pinnedApps.contains(a.packageName);
      final bPinned = pinnedApps.contains(b.packageName);
      if (aPinned == bPinned) {
        return a.appName.compareTo(b.appName);
      }
      return aPinned ? -1 : 1;
    });

    setState(() {
      apps = list;
      filteredApps = list;
      loading = false;
    });
  }

  void _onSearch() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredApps = apps
          .where((a) => a.appName.toLowerCase().contains(query))
          .toList();
    });
  }

  Future<void> togglePin(String pkg) async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      pinnedApps.contains(pkg) ? pinnedApps.remove(pkg) : pinnedApps.add(pkg);
    });

    await prefs.setStringList('pinned_apps', pinnedApps.toList());
    loadApps();
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  /// 🔥 FIXED BODY (NO LIMIT TAB)
  Widget buildBody() {
    if (currentIndex == 0) {
      // ✅ HOME → ALL APPS
      return loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredApps.length,
              itemBuilder: (_, i) {
                final app = filteredApps[i];
                final pinned = pinnedApps.contains(app.packageName);

                return Card(
                  child: ListTile(
                    leading: Image.memory(app.icon, width: 40),
                    title: Text(app.appName),
                    trailing: IconButton(
                      icon: Icon(
                        pinned ? Icons.star : Icons.star_border,
                        color: pinned ? Colors.amber : Colors.grey,
                      ),
                      onPressed: () => togglePin(app.packageName),
                    ),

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
                    onLongPress: () => togglePin(app.packageName),
                  ),
                );
              },
            );
    }

    if (currentIndex == 1) {
      return const UsageReportScreen();
    }

    if (currentIndex == 2) {
      return const SettingsScreen();
    }

    if (currentIndex == 3) {
      return const ReminderScreen();
    }
    // if (currentIndex == 4) {
    //   return const UsageScreen();
    // }

    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: ValueKey(Theme.of(context).brightness),

      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("DIGITAL DETOX"),
              accountEmail: Text("digitaldetox@email.com"),
            ),

            /// 🔔 Usage Notifications
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Usage Notifications"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UsageNotificationScreen(),
                  ),
                );
              },
            ),

            /// ⏱ App Limits
            ListTile(
              leading: const Icon(Icons.timer),
              title: const Text("App Limits"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AppLimitsScreen()),
                );
              },
            ),

            /// ⭐ Favourite Apps
            ListTile(
              leading: const Icon(Icons.star),
              title: const Text("Favourite Apps"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FavouriteAppsScreen(),
                  ),
                );
              },
            ),

            /// 👤 Profile
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),

            const Spacer(),

            /// 🚪 Logout
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.green),
              title: const Text(
                "Logout",
                style: TextStyle(color: Colors.green),
              ),
              onTap: logout,
            ),
          ],
        ),
      ),
      appBar: AppBar(
        leading: Builder(
          builder: (c) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(c).openDrawer(),
          ),
        ),
        title: currentIndex == 0
            ? SizedBox(
                height: 40,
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
              )
            : const Text("Digital Detox"),
      ),

      body: buildBody(),

      /// ✅ FIXED BOTTOM NAV (LIMIT REMOVED)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => setState(() => currentIndex = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: "Report",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "Reminders"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Usage"),
        ],
      ),
    );
  }
}
