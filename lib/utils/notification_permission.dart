import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 👇 conditional import (VERY IMPORTANT)
import 'notification_permission_mobile.dart'
if (dart.library.html) 'notification_permission_web.dart';

class NotificationPermission {
  static const String _askedKey = "notification_permission_asked";

  static Future<void> showPermissionDialog(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();

    final alreadyAsked = prefs.getBool(_askedKey) ?? false;
    if (alreadyAsked) return;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Allow Notifications"),
        content: const Text(
          "This app would like to send you notifications to help you stay focused and manage your digital habits.",
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await prefs.setBool(_askedKey, true);
              Navigator.pop(context);
            },
            child: const Text("Don’t Allow"),
          ),
          ElevatedButton(
            onPressed: () async {
              await requestNotificationPermission();
              await prefs.setBool(_askedKey, true);
              Navigator.pop(context);
            },
            child: const Text("Allow"),
          ),
        ],
      ),
    );
  }
}