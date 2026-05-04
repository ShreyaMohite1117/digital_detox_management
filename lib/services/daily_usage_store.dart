import 'package:shared_preferences/shared_preferences.dart';
import 'app_usage_service.dart';

class DailyUsageStore {
  static const String _key = 'daily_app_usage';

  static String _dateKey(DateTime d) =>
      '${d.year}-${d.month}-${d.day}';

  /// ✅ SAVE TODAY'S APP-WISE USAGE
  static Future<void> saveToday() async {
    final prefs = await SharedPreferences.getInstance();
    final todayKey = _dateKey(DateTime.now());

    final todayUsage = await AppUsageService.getTodayUsage();
    final stored = prefs.getStringList(_key) ?? [];

    // Remove old entries for today
    stored.removeWhere((e) => e.startsWith(todayKey));

    todayUsage.forEach((pkg, min) {
      stored.add('$todayKey|$pkg|$min');
    });

    await prefs.setStringList(_key, stored);
  }

  /// ✅ APP-WISE USAGE FOR LAST [days] (Daily / Weekly / Monthly)
  static Future<Map<String, int>> getUsageForDays(int days) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_key) ?? [];

    final now = DateTime.now();
    final Map<String, int> result = {};

    for (int i = 0; i < days; i++) {
      final dayKey = _dateKey(
        DateTime(now.year, now.month, now.day)
            .subtract(Duration(days: i)),
      );

      for (final row in stored) {
        if (row.startsWith(dayKey)) {
          final parts = row.split('|');
          final pkg = parts[1];
          final min = int.parse(parts[2]);
          result[pkg] = (result[pkg] ?? 0) + min;
        }
      }
    }
    return result;
  }

  /// ✅ DAY-WISE TOTALS FOR LAST 7 DAYS (Mon–Sun BAR GRAPH)
  static Future<List<int>> getLast7DaysTotals() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_key) ?? [];

    final now = DateTime.now();
    List<int> totals = [];

    for (int i = 6; i >= 0; i--) {
      final dayKey = _dateKey(
        DateTime(now.year, now.month, now.day)
            .subtract(Duration(days: i)),
      );

      int total = 0;

      for (final row in stored) {
        if (row.startsWith(dayKey)) {
          final parts = row.split('|');
          total += int.parse(parts[2]);
        }
      }

      totals.add(total);
    }

    return totals; // length = 7
  }
}