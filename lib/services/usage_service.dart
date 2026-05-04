import 'package:flutter/services.dart';

class UsageService {
  static const _channel = MethodChannel('digital_detox/usage');

  static Future<int> getUsageSeconds(String pkg) async {
    return await _channel.invokeMethod('getUsageSeconds', pkg);
  }

  static Future<void> setLimit(String pkg, int minutes) async {
    await _channel.invokeMethod('setLimit', {
      'package': pkg,
      'minutes': minutes,
    });
  }

  static Future<int> getLimit(String pkg) async {
    return await _channel.invokeMethod('getLimit', pkg);
  }

  static Future<void> startMonitoring() async {
    await _channel.invokeMethod('startMonitoring');
  }
}