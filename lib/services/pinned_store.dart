import 'package:shared_preferences/shared_preferences.dart';

class PinnedStore {
  static const _key = "pinned_items";

  static Future<List<String>> getPinned() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  static Future<void> togglePin(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];

    if (list.contains(id)) {
      list.remove(id);
    } else {
      list.add(id);
    }

    await prefs.setStringList(_key, list);
  }
}