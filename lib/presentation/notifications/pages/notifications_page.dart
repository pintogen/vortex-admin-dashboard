import 'package:flutter/material.dart';

import '../../shared/widgets/dashboard_shell.dart';
import '../../../data/mock/mock_notifications.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: Card(
                child: ListView.builder(
                  itemCount: mockNotifications.length,
                  itemBuilder: (context, index) {
                    final notification =
                        mockNotifications[index];

                    return ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.notifications),
                      ),
                      title: Text(notification.title),
                      subtitle: Text(notification.message),
                      trailing: Text(notification.time),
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