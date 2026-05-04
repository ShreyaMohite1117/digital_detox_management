import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_limit.dart';

class AppLimitService {
  static const _key = "app_limits";

  static Future<List<AppLimit>> getLimits() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map(AppLimit.fromStorage).toList();
  }

  static Future<void> saveLimit(AppLimit limit) async {
    final prefs = await SharedPreferences.getInstance();
    final limits = await getLimits();

    limits.removeWhere((l) => l.packageName == limit.packageName);
    limits.add(limit);

    await prefs.setStringList(
      _key,
      limits.map((e) => e.toStorage()).toList(),
    );
  }
}