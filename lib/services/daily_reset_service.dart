import 'package:shared_preferences/shared_preferences.dart';

class DailyResetService {
  static const _key = "last_reset_date";

  static Future<void> resetIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);

    final last = prefs.getString(_key);

    if (last != today) {
      // Reset happens automatically because usage stats are per day
      await prefs.setString(_key, today);
    }
  }
}