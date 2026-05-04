import 'package:usage_stats/usage_stats.dart';

class AppUsageService {
  /// 🔐 CHECK USAGE PERMISSION
  static Future<bool> hasPermission() async {
    return await UsageStats.checkUsagePermission() ?? false;
  }

  /// 🔐 OPEN USAGE ACCESS SETTINGS
  static Future<void> requestPermission() async {
    await UsageStats.grantUsagePermission();
  }

  /// 📊 GET TODAY'S APP USAGE (minutes)
  static Future<Map<String, int>> getTodayUsage() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);

    final stats = await UsageStats.queryUsageStats(
      startOfDay.millisecondsSinceEpoch as DateTime,
      now.millisecondsSinceEpoch as DateTime,
    );

    final Map<String, int> usage = {};

    for (final app in stats) {
      final ms =
          int.tryParse(app.totalTimeInForeground ?? '0') ?? 0;

      if (ms > 0 && app.packageName != null) {
        usage[app.packageName!] =
            (usage[app.packageName!] ?? 0) +
                (ms / 60000).round();
      }
    }

    return usage;
  }
}