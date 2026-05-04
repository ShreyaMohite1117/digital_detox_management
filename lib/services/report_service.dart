// import 'daily_usage_store.dart';
//
// enum ReportRange { daily, weekly, monthly }
//
// class ReportService {
//   static Future<Map<String, int>> getReport(ReportRange range) {
//     switch (range) {
//       case ReportRange.daily:
//         return DailyUsageStore.getUsageForDays(1);
//       case ReportRange.weekly:
//         return DailyUsageStore.getUsageForDays(7);
//       case ReportRange.monthly:
//         return DailyUsageStore.getUsageForDays(30);
//     }
//   }
// }
import 'daily_usage_store.dart';

enum ReportRange { daily, weekly, monthly }

class ReportService {
  static Future<Map<String, int>> getReport(ReportRange range) {
    switch (range) {
      case ReportRange.daily:
        return DailyUsageStore.getUsageForDays(1);
      case ReportRange.weekly:
        return DailyUsageStore.getUsageForDays(7);
      case ReportRange.monthly:
        return DailyUsageStore.getUsageForDays(30);
      default:
        return DailyUsageStore.getUsageForDays(1);
    }
  }
}