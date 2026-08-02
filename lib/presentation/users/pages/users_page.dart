import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/user_model.dart';
import '../../../providers/user_provider.dart';
import '../../../services/csv_service.dart';

import '../../shared/widgets/dashboard_shell.dart';

import '../widgets/add_user_dialog.dart';
import '../widgets/user_stats_cards.dart';
import '../widgets/users_data_table.dart';
import '../widgets/users_filter_bar.dart';
import '../widgets/users_search_bar.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Users Management',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            const UserStatsCards(),

            const SizedBox(height: 24),

            Row(
              children: [
                const Expanded(
                  child: UsersSearchBar(),
                ),

                const SizedBox(width: 16),

                const UsersFilterBar(),

                const SizedBox(width: 16),

                OutlinedButton.icon(
                  onPressed: () {
                    final users =
                        context.read<UserProvider>().users;

                    CsvService.exportUsers(users);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Users exported successfully.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.download),
                  label: const Text('Export CSV'),
                ),

                const SizedBox(width: 12),

                ElevatedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AddUserDialog(
                          onSave: (UserModel user) {
                            context
                                .read<UserProvider>()
                                .addUser(user);
                          },
                        );
                      },
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add User'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Expanded(
              child: UsersDataTable(),
            ),
          ],
        ),
      ),
    );
  }
}