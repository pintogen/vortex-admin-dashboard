import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';

class UsersFilterBar extends StatelessWidget {
  const UsersFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 180,
          child: DropdownButtonFormField<String>(
            initialValue: 'All',
            decoration: const InputDecoration(
              labelText: 'Role',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 'All', child: Text('All')),
              DropdownMenuItem(value: 'Admin', child: Text('Admin')),
              DropdownMenuItem(value: 'Manager', child: Text('Manager')),
              DropdownMenuItem(value: 'Editor', child: Text('Editor')),
              DropdownMenuItem(value: 'Support', child: Text('Support')),
              DropdownMenuItem(value: 'Viewer', child: Text('Viewer')),
            ],
            onChanged: (value) {
              context
                  .read<UserProvider>()
                  .filterByRole(value!);
            },
          ),
        ),

        const SizedBox(width: 16),

        SizedBox(
          width: 180,
          child: DropdownButtonFormField<String>(
            initialValue: 'All',
            decoration: const InputDecoration(
              labelText: 'Status',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 'All', child: Text('All')),
              DropdownMenuItem(value: 'Active', child: Text('Active')),
              DropdownMenuItem(value: 'Inactive', child: Text('Inactive')),
              DropdownMenuItem(value: 'Pending', child: Text('Pending')),
            ],
            onChanged: (value) {
              context
                  .read<UserProvider>()
                  .filterByStatus(value!);
            },
          ),
        ),
      ],
    );
  }
}