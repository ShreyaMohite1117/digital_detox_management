import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/notification_service.dart';

class LimitsScreen extends StatefulWidget {
  final Map<String, int> usageMinutes;

  const LimitsScreen({
    super.key,
    required this.usageMinutes,
  });

  @override
  State<LimitsScreen> createState() => _LimitsScreenState();
}

class _LimitsScreenState extends State<LimitsScreen> {
  Map<String, int> limits = {};

  @override
  void initState() {
    super.initState();
    _loadLimits();
  }

  Future<void> _loadLimits() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<String, int> temp = {};

    for (final app in widget.usageMinutes.keys) {
      temp[app] = prefs.getInt(app) ?? 0;
    }

    setState(() => limits = temp);
  }

  Future<void> _setLimit(String app) async {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Set limit for $app (minutes)"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration:
          const InputDecoration(hintText: "e.g. 60"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final limit =
                  int.tryParse(controller.text) ?? 0;

              final prefs =
              await SharedPreferences.getInstance();
              await prefs.setInt(app, limit);

              setState(() => limits[app] = limit);

              // 🔔 Check limit
              final used = widget.usageMinutes[app] ?? 0;
              if (limit > 0 && used >= limit) {
                NotificationService.showLimitWarning(
                    app, limit);
              }

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  String _formatTime(int min) {
    final h = min ~/ 60;
    final m = min % 60;
    return h == 0 ? "${m}m" : "${h}h ${m}m";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App Limits")),
      body: ListView(
        children: widget.usageMinutes.entries.map((e) {
          final app = e.key;
          final used = e.value;
          final limit = limits[app] ?? 0;

          final double percent =
          limit > 0 ? (used / limit).clamp(0.0, 1.0).toDouble() : 0.0;

          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(app),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Used: ${_formatTime(used)}"),
                  if (limit > 0)
                    LinearProgressIndicator(
                      value: percent,
                      color: percent >= 1
                          ? Colors.red
                          : Colors.blue,
                    ),
                  if (limit > 0)
                    Text("Limit: ${_formatTime(limit)}"),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.timer),
                onPressed: () => _setLimit(app),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}