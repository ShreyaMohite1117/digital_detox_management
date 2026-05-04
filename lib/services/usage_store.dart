import 'package:shared_preferences/shared_preferences.dart';

class UsageStore {
  static const _key = "daily_usage";

  /// Save today's usage for an app
  static Future<void> saveTodayUsage(
      String pkg, int seconds) async {
    final prefs = await SharedPreferences.getInstance();

    final today =
    DateTime.now().toIso8601String().substring(0, 10); // yyyy-mm-dd

    final data = prefs.getStringList(_key) ?? [];

    data.removeWhere(
            (e) => e.startsWith("$today|$pkg|"));

    data.add("$today|$pkg|$seconds");

    await prefs.setStringList(_key, data);
  }

  /// Get all usage records
  static Future<List<String>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }
}