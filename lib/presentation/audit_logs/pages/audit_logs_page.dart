import 'package:flutter/material.dart';

import '../../shared/widgets/dashboard_shell.dart';
import '../../../data/mock/mock_audit_logs.dart';

class AuditLogsPage extends StatelessWidget {
  const AuditLogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Audit Logs',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: Card(
                child: ListView.builder(
                  itemCount: mockAuditLogs.length,
                  itemBuilder: (context, index) {
                    final log = mockAuditLogs[index];

                    return ListTile(
                      leading: const Icon(Icons.history),
                      title: Text(log.action),
                      subtitle: Text(log.user),
                      trailing: Text(log.date),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}