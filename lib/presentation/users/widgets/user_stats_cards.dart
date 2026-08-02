import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';

class UserStatsCards extends StatelessWidget {
  const UserStatsCards({super.key});

  @override
  Widget build(BuildContext context) {
    final users = context.watch<UserProvider>().users;

    final totalUsers = users.length;
    final admins =
        users.where((u) => u.role == 'Admin').length;
    final active =
        users.where((u) => u.status == 'Active').length;
    final pending =
        users.where((u) => u.status == 'Pending').length;

    return Row(
      children: [
        Expanded(
          child: _card(
            'Total Users',
            totalUsers.toString(),
            Icons.people,
            Colors.blue,
          ),
        ),

        const SizedBox(width: 20),

        Expanded(
          child: _card(
            'Admins',
            admins.toString(),
            Icons.admin_panel_settings,
            Colors.deepPurple,
          ),
        ),

        const SizedBox(width: 20),

        Expanded(
          child: _card(
            'Active',
            active.toString(),
            Icons.check_circle,
            Colors.green,
          ),
        ),

        const SizedBox(width: 20),

        Expanded(
          child: _card(
            'Pending',
            pending.toString(),
            Icons.pending_actions,
            Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _card(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(
                icon,
                color: color,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}