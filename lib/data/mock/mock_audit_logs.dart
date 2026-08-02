import '../models/audit_log_model.dart';

final mockAuditLogs = [
  AuditLogModel(
    action: 'Created User',
    user: 'Admin',
    date: '2026-07-14',
  ),
  AuditLogModel(
    action: 'Deleted User',
    user: 'Admin',
    date: '2026-07-14',
  ),
  AuditLogModel(
    action: 'Updated Settings',
    user: 'Manager',
    date: '2026-07-13',
  ),
  AuditLogModel(
    action: 'Password Reset',
    user: 'Support',
    date: '2026-07-13',
  ),
];