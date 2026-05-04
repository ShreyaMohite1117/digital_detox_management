import 'app_usage_service.dart';
import 'app_limit_service.dart';
import 'notification_service.dart';
import 'block_overlay_service.dart';

class UsageLimitEnforcer {
  static Future<void> enforce() async {
    final limits = await AppLimitService.getLimits();
    final usage = await AppUsageService.getTodayUsage();

    for (final limit in limits) {
      final used = usage[limit.packageName] ?? 0;

      if (limit.limitMinutes <= 0) continue;

      final int eightyPercent =
      (limit.limitMinutes * 0.8).toInt();

      /// ⏰ 80% WARNING (NOTIFICATION ONLY)
      if (used >= eightyPercent && used < limit.limitMinutes) {
        await NotificationService.showLimitWarning(
          limit.appName,
          limit.limitMinutes,
        );
      }

      /// 🚫 LIMIT REACHED → SHOW OVERLAY (NOT FORCE BLOCK)
      if (used >= limit.limitMinutes) {
        await BlockOverlayService.show(
          limit.appName,
          limit.packageName,
        );
      }
    }
  }
}