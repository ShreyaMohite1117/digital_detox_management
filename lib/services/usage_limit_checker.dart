import 'app_usage_service.dart';
import 'app_limit_service.dart';
import 'notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UsageLimitChecker {
  static Future<void> checkLimits() async {
    final limits = await AppLimitService.getLimits();
    final usage = await AppUsageService.getTodayUsage();
    final prefs = await SharedPreferences.getInstance();

    for (final limit in limits) {
      final used = usage[limit.packageName] ?? 0;

      if (limit.limitMinutes <= 0) continue;

      final notifiedKey = "limit_notified_${limit.packageName}";
      final alreadyNotified = prefs.getBool(notifiedKey) ?? false;

      if (used >= limit.limitMinutes && !alreadyNotified) {
        await NotificationService.showLimitWarning(
          limit.appName,
          limit.limitMinutes,
        );

        // ✅ mark as notified so it doesn’t repeat
        await prefs.setBool(notifiedKey, true);
      }
    }
  }
}