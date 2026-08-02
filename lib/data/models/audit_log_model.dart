class AuditLogModel {
  final String action;
  final String user;
  final String date;

  AuditLogModel({
    required this.action,
    required this.user,
    required this.date,
  });
}