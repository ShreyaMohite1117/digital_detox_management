import 'package:shared_preferences/shared_preferences.dart';

class LimitStore {
  static const _key = "app_limits";

  /// Save or update limit
  static Future<void> saveLimit(String pkg, int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    final map = prefs.getStringList(_key) ?? [];

    // remove old if exists
    map.removeWhere((e) => e.startsWith("$pkg|"));

    map.add("$pkg|$minutes");
    await prefs.setStringList(_key, map);
  }

  /// Get all saved limits
  static Future<Map<String, int>> getLimits() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];

    return {
      for (var e in list)
        e.split('|')[0]: int.parse(e.split('|')[1])
    };
  }

  /// Delete limit
  static Future<void> deleteLimit(String pkg) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];

    list.removeWhere((e) => e.startsWith("$pkg|"));
    await prefs.setStringList(_key, list);
  }
}