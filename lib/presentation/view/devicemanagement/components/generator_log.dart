
class GeneratorLog {
  final String timestamp;
  final String sn;
  final LogStatus status;
  final String alarmCategory;
  final String details;

  GeneratorLog({
    required this.timestamp,
    required this.sn,
    required this.status,
    required this.alarmCategory,
    required this.details,
  });
}
enum LogStatus {
  on,
  off,
  starting,
}