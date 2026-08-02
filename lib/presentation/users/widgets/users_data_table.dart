import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';
import '../../../providers/activity_provider.dart';
import 'edit_user_dialog.dart';

class UsersDataTable extends StatelessWidget {
  const UsersDataTable({super.key});

  Color getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Inactive':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final users = context.watch<UserProvider>().users;

    return Card(
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Name')),
                DataColumn(label: Text('Email')),
                DataColumn(label: Text('Role')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Actions')),
              ],
              rows: users.map((user) {
                return DataRow(
                  cells: [
                    DataCell(Text(user.name)),
                    DataCell(Text(user.email)),
                    DataCell(Text(user.role)),

                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: getStatusColor(user.status)
                              .withValues(alpha: 0.15),
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                        child: Text(
                          user.status,
                          style: TextStyle(
                            color: getStatusColor(user.status),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) =>
                                    EditUserDialog(
                                  user: user,
                                ),
                              );
                            },
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return AlertDialog(
                                    title: const Text(
                                      'Delete User',
                                    ),
                                    content: Text(
                                      'Are you sure you want to delete ${user.name}?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(
                                            dialogContext,
                                          );
                                        },
                                        child: const Text(
                                          'Cancel',
                                        ),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          context
                                              .read<ActivityProvider>()
                                              .addActivity(
                                                'Deleted ${user.name}',
                                              );




                                          context
                                              .read<UserProvider>()
                                              .deleteUser(user);

                                          Navigator.pop(
                                            dialogContext,
                                          );
                                        },
                                        child: const Text(
                                          'Delete',
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}