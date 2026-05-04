import 'package:usage_stats/usage_stats.dart';

class WeeklyReportService {
  /// 🔵 App-wise total usage (last 7 days)
  static Future<Map<String, int>> getWeeklyAppUsage() async {
    final now = DateTime.now();
    final start = now.subtract(const Duration(days: 7));

    final stats = await UsageStats.queryUsageStats(
      start.millisecondsSinceEpoch as DateTime,
      now.millisecondsSinceEpoch as DateTime,
    );

    final Map<String, int> appUsage = {};

    for (final app in stats) {
      final ms =
          int.tryParse(app.totalTimeInForeground ?? '0') ?? 0;

      if (ms > 0 && app.packageName != null) {
        appUsage[app.packageName!] =
            (appUsage[app.packageName!] ?? 0) +
                (ms / 60000).round(); // minutes
      }
    }

    // Remove very small usage (<1 min)
    appUsage.removeWhere((key, value) => value <= 0);

    return appUsage;
  }
}