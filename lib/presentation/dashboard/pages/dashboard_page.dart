import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';
import '../../shared/widgets/dashboard_shell.dart';
import '../widgets/activity_feed.dart';
import '../widgets/revenue_chart.dart';
import '../widgets/users_table.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final users = context.watch<UserProvider>().users;

    final totalUsers = users.length;
    final adminCount =
        users.where((user) => user.role == 'Admin').length;
    final managerCount =
        users.where((user) => user.role == 'Manager').length;
    final editorCount =
        users.where((user) => user.role == 'Editor').length;
    final activeUsers =
        users.where((user) => user.status == 'Active').length;

    return DashboardShell(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 2.2,
              children: [
                _buildCard(
                  'Total Users',
                  totalUsers.toString(),
                  Icons.people,
                  Colors.blue,
                ),
                _buildCard(
                  'Admins',
                  adminCount.toString(),
                  Icons.admin_panel_settings,
                  Colors.deepPurple,
                ),
                _buildCard(
                  'Managers',
                  managerCount.toString(),
                  Icons.manage_accounts,
                  Colors.orange,
                ),
                _buildCard(
                  'Editors',
                  editorCount.toString(),
                  Icons.edit,
                  Colors.green,
                ),
                _buildCard(
                  'Active Users',
                  activeUsers.toString(),
                  Icons.check_circle,
                  Colors.teal,
                ),
                _buildCard(
                  'Revenue',
                  '\$86,400',
                  Icons.attach_money,
                  Colors.green,
                ),
                _buildCard(
                  'Projects',
                  '245',
                  Icons.work,
                  Colors.indigo,
                ),
                _buildCard(
                  'Growth',
                  '+24%',
                  Icons.trending_up,
                  Colors.pink,
                ),
              ],
            ),

            const SizedBox(height: 30),

            const RevenueChart(),

            const SizedBox(height: 30),

            SizedBox(
              height: 420,
              child: Row(
                children: [
                  const Expanded(
                    flex: 2,
                    child: UsersTable(),
                  ),

                  const SizedBox(width: 20),

                  const Expanded(
                    child: ActivityFeed(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(
                icon,
                color: color,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Builder(
  builder: (context) {
    return Text(
      title,
      style: TextStyle(
        color: Theme.of(context)
            .colorScheme
            .onSurface
            .withValues(alpha: 0.65),
      ),
    );
  },
),
                  const SizedBox(height: 8),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 24,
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