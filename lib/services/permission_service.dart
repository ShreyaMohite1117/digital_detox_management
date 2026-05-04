import 'package:flutter/services.dart';

class PermissionService {
  static const MethodChannel _channel =
  MethodChannel('digital_detox/permissions');

  /// Check if Usage Access is granted
  static Future<bool> hasUsagePermission() async {
    return await _channel.invokeMethod('hasUsagePermission');
  }

  /// Open Usage Access settings screen
  static Future<void> openUsageSettings() async {
    await _channel.invokeMethod('openUsageSettings');
  }
}