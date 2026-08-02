import 'package:flutter/material.dart';

import '../../shared/widgets/dashboard_shell.dart';
import '../widgets/revenue_chart.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Analytics Dashboard',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: _metricCard(
                    'Revenue',
                    '\$125,000',
                    Icons.attach_money,
                    Colors.green,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: _metricCard(
                    'Users',
                    '12,540',
                    Icons.people,
                    Colors.blue,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: _metricCard(
                    'Growth',
                    '+24%',
                    Icons.trending_up,
                    Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Expanded(
              child: RevenueChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),

            const SizedBox(width: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}