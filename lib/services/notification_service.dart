import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    await _notifications.initialize(
      const InitializationSettings(android: androidSettings),
    );
  }

  /// ✅ ONLY METHOD YOU USE
  static Future<void> showLimitWarning(
      String appName, int limitMinutes) async {
    await _notifications.show(
      0,
      "Usage Limit Reached",
      "$appName exceeded $limitMinutes minutes today",
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'limit_channel',
          'App Usage Limits',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }
}