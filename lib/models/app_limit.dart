class AppLimit {
  final String packageName;
  final String appName;
  final int limitMinutes;

  AppLimit({
    required this.packageName,
    required this.appName,
    required this.limitMinutes,
  });

  String toStorage() =>
      "$packageName||$appName||$limitMinutes";

  static AppLimit fromStorage(String raw) {
    final parts = raw.split("||");
    return AppLimit(
      packageName: parts[0],
      appName: parts[1],
      limitMinutes: int.parse(parts[2]),
    );
  }
}