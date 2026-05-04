// // import 'package:flutter/services.dart';
// //
// // class UsageReportService {
// //
// //   static const _channel =
// //   MethodChannel("digital_detox/usage");
// //
// //   static Future<List<dynamic>> getUsage(String type) async {
// //
// //     final result =
// //     await _channel.invokeMethod("getUsageReport", type);
// //
// //     return result;
// //   }
// // }
// import 'package:usage_stats/usage_stats.dart';
//
// class UsageReportService {
//
//   static Future<List<Map<String, dynamic>>> getUsage(String type) async {
//
//     DateTime endDate = DateTime.now();
//     DateTime startDate;
//
//     if (type == "day") {
//       startDate = endDate.subtract(const Duration(days: 1));
//     } else if (type == "week") {
//       startDate = endDate.subtract(const Duration(days: 7));
//     } else if (type == "month") {
//       startDate = DateTime(endDate.year, endDate.month - 1, endDate.day);
//     } else {
//       startDate = DateTime(endDate.year - 1, endDate.month, endDate.day);
//     }
//
//     List<UsageInfo> usageStats = await UsageStats.queryUsageStats(
//       startDate,
//       endDate,
//     );
//
//     List<Map<String, dynamic>> apps = [];
//
//     for (var info in usageStats) {
//
//       int usageTime = int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;
//
//       if (usageTime > 0) {
//
//         apps.add({
//           "appName": info.packageName,
//           "usageTime": usageTime,
//           "lastUsed": int.tryParse(info.lastTimeUsed ?? "0") ?? 0
//         });
//       }
//     }
//
//     apps.sort((a, b) =>
//         b["usageTime"].compareTo(a["usageTime"]));
//
//     return apps;
//   }
// }
import 'package:usage_stats/usage_stats.dart';
import 'package:device_apps/device_apps.dart';

class UsageReportService {

  static Future<List<Map<String, dynamic>>> getUsage(String type) async {

    DateTime endDate = DateTime.now();
    DateTime startDate;

    /// TIME FILTER
    if (type == "today") {

      startDate = DateTime(
        endDate.year,
        endDate.month,
        endDate.day,
      );

    } else if (type == "week") {

      startDate = endDate.subtract(
        const Duration(days: 7),
      );

    } else if (type == "month") {

      startDate = DateTime(
        endDate.year,
        endDate.month,
        1,
      );

    } else {

      startDate = DateTime(
        endDate.year - 1,
        endDate.month,
        endDate.day,
      );
    }

    /// GET USAGE DATA
    List<UsageInfo> usageStats =
    await UsageStats.queryUsageStats(
      startDate,
      endDate,
    );

    List<Map<String, dynamic>> apps = [];

    for (var info in usageStats) {

      if (info.packageName == null) continue;

      int usageTime =
          int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;

      if (usageTime > 0) {

        String packageName = info.packageName!;

        String appName = packageName;

        try {

          Application? app =
          await DeviceApps.getApp(packageName, true);

          if (app != null) {
            appName = app.appName;
          }

        } catch (_) {}

        apps.add({

          "appName": appName,
          "packageName": packageName,
          "usageTime": usageTime,
          "lastUsed":
          int.tryParse(info.lastTimeUsed ?? "0") ?? 0,
        });
      }
    }

    /// SORT BY MOST USED
    apps.sort(
          (a, b) =>
          b["usageTime"].compareTo(a["usageTime"]),
    );

    return apps;
  }
}